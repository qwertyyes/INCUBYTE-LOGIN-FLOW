const { Given, When, Then, BeforeAll, Before, After, AfterAll } = require('@cucumber/cucumber');
const { expect } = require('@playwright/test');
const { chromium } = require('playwright');
const { RegistrationPage } = require('../pages/registrationPage');
const { LoginPage } = require('../pages/loginPage');
const { AccountPage } = require('../pages/accountPage');

//////////////////////////
// Launch browser once for all scenarios
//////////////////////////
BeforeAll(async function () {
    global.browser = await chromium.launch({ headless: false });
    global.context = await global.browser.newContext();
});

AfterAll(async function () {
    if (global.context) await global.context.close();
    if (global.browser) await global.browser.close();
});

Before(async function () {
    this.page = await global.context.newPage();
});

After(async function () {
    if (this.accountPage) {
        try {
            // Wait before printing balance
            console.log("⏳ Waiting 5 seconds before printing balance...");
            await this.page.waitForTimeout(5000);

            const balanceLocator = this.page.locator('#accountTable tbody td b', { hasText: /^\$/ });
            const balanceCount = await balanceLocator.count();
            if (balanceCount > 0) {
                const balance = await this.accountPage.getBalance();
                console.log('💰 Account Balance before logout:', balance);
            } else {
                console.warn('⚠️ Balance table not found. Skipping balance print.');
            }

            // Wait before logout
            console.log("⏳ Waiting 5 seconds before logout...");
            await this.page.waitForTimeout(5000);

            const logoutBtn = this.page.locator('a[href="logout.htm"]');
            if (await logoutBtn.count() > 0) {
                await logoutBtn.click();
                await this.page.waitForURL(/index\.htm|login\.htm/, { timeout: 15000 });
                console.log(' Logged out successfully.');
            } else {
                console.warn(' Logout button not found. Skipping logout.');
            }
        } catch (err) {
            console.error(' Error during balance display/logout:', err.message);
        } finally {
            this.accountPage = null;
        }
    }

    if (this.page && !this.page.isClosed()) await this.page.close();
});

//////////////////////////
// Steps
//////////////////////////
Given('I open ParaBank homepage', async function () {
    await this.page.goto('https://parabank.parasoft.com/parabank/index.htm?ConnType=JDBC');
});

When('I click on the Register link', async function () {
    await this.page.locator('a[href*="register.htm"]').first().click();
    this.registrationPage = new RegistrationPage(this.page);
});

When('I register a new user with details:', async function (dataTable) {
    const data = dataTable.rowsHash();
    const registrationPage = new RegistrationPage(this.page);

    await registrationPage.fillForm(data);
    await registrationPage.submit();

    // Check if username already exists
    const errorMsg = await this.page.locator('.error').textContent().catch(() => null);
    if (errorMsg && errorMsg.includes('already exists')) {
        console.log(`⚠️ Username "${data.username}" already exists, skipping registration.`);
        this.registeredUsername = data.username;
        this.registeredPassword = data.password;
        // Go to login page
        await this.page.goto('https://parabank.parasoft.com/parabank/index.htm?ConnType=JDBC');
        return;
    }

    // Otherwise, registration succeeded
    await expect(this.page.locator('#rightPanel')).toContainText('Your account was created successfully');

    this.registeredUsername = data.username;
    this.registeredPassword = data.password;

    // Wait before login
    console.log("⏳ Waiting 5 seconds after registration...");
    await this.page.waitForTimeout(5000);
});

When('I login with registered credentials', async function () {
    if (!this.registeredUsername || !this.registeredPassword) {
        console.warn('⚠️ No valid credentials found, skipping login.');
        return;
    }

    this.loginPage = new LoginPage(this.page);
    await this.loginPage.open();
    await this.loginPage.login(this.registeredUsername, this.registeredPassword);

    // Wait after login
    console.log("⏳ Waiting 5 seconds after login...");
    await this.page.waitForTimeout(5000);

    // Wait until balance table is visible
    await this.page.waitForSelector('#accountTable tbody td b', { timeout: 10000 }).catch(() => {
        throw new Error('⚠️ Balance table not found after login.');
    });

    this.accountPage = new AccountPage(this.page);

    // Display balance
    const balance = await this.accountPage.getBalance();
    console.log('💰 Account Balance after login:', balance);

    // Wait before logout
    console.log("⏳ Waiting 5 seconds before logout...");
    await this.page.waitForTimeout(5000);
});
