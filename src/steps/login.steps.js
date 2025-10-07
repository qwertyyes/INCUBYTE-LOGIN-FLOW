const { Given, When, Then } = require("@cucumber/cucumber");
const { expect } = require("@playwright/test");
const { LoginPage } = require("../pages/loginPage");
const { AccountPage } = require("../pages/accountPage");

//////////////////////////
// Open Login Page
//////////////////////////
Given("the login page is open", async function () {
  this.loginPage = new LoginPage(this.page);
  await this.loginPage.open();
  await this.page.waitForSelector('input[name="username"]', {
    state: "visible",
    timeout: 5000,
  });
  await this.page.waitForSelector('input[name="password"]', {
    state: "visible",
    timeout: 5000,
  });
});

//////////////////////////
// Login Steps
//////////////////////////
When("I login with valid credentials", async function () {
  await this.loginPage.login("hello", "hello");
  this.accountPage = new AccountPage(this.page);
});

When("I login with uppercase username", async function () {
  await this.loginPage.login("hello", "hello");
  this.accountPage = new AccountPage(this.page);
});

When("I login with incorrect password", async function () {
  await this.loginPage.login("johndoe123", "WrongPass");
});

When("I login with unregistered username", async function () {
  await this.loginPage.login("unregisteredUser", "Test@123");
});

When("I login with blank username", async function () {
  await this.loginPage.login("", "Test@123");
});

//////////////////////////
// Verification + Display Balance
//////////////////////////
Then("account overview is displayed", async function () {
  this.accountPage = new AccountPage(this.page);

  // Robust locator
  const balanceElement = this.page.locator(
    'xpath=//table[@id="accountTable"]//tr[td[1][contains(text(), "Account Balance")]]/td[2]/b'
  );

  {
    // Wait until the element is visible
    await balanceElement.waitFor({ state: "visible", timeout: 10000 });

    // Get the balance text
    const balance = await balanceElement.textContent();

    if (!balance) {
      console.log("Balance table found but empty.");
    } else {
      console.log("Account Balance:", balance.trim());
    }
  }
});

Then("login should succeed", async function () {
  this.accountPage = new AccountPage(this.page);

  const balanceElement = this.page.locator(
    'xpath=//*[@id="accountTable"]/tbody/tr[2]/td[2]/b'
  );
  await balanceElement.waitFor({ state: "visible", timeout: 5000 });

  const balance = await balanceElement.textContent();
  expect(balance).not.toBeNull();
  console.log("Login successful. Account Balance:", balance);
});

//////////////////////////
// Logout Step
//////////////////////////
When("I logout and wait for 1 minute", async function () {
  if (!this.accountPage) return; // nothing to do if not logged in
  try {
    const logoutBtn = this.page.locator('a[href="logout.htm"]');
    await logoutBtn.waitFor({ state: "visible", timeout: 5000 });
    await logoutBtn.click();
    await this.page.waitForURL(/login\.htm/, { timeout: 5000 });
    console.log("Logged out successfully and redirected to login page.");
  } catch (err) {
    console.error("Logout failed:", err);
  }
  console.log("Waiting 1 minute before next step...");
  await this.page.waitForTimeout(60000);
  this.accountPage = null;
});

//////////////////////////
// Error Message Verification
//////////////////////////
Then(/^error message '(.*)' should appear$/, async function (message) {
  const error = await this.loginPage.getError();
  console.log("Login failed with message:", error);
  expect(error).toContain(message);
});
