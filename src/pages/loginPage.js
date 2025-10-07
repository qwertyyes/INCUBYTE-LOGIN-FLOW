class LoginPage {
    constructor(page) {
        this.page = page;

        // Correct selectors for ParaBank login page
        this.usernameInput = 'input[name="username"]';
        this.passwordInput = 'input[name="password"]';
        this.loginBtn = 'input[value="Log In"]';
        this.errorMsg = '.error'; // adjust if needed
    }

    async open() {
        await this.page.goto('https://parabank.parasoft.com/parabank/index.htm', {
            waitUntil: 'domcontentloaded',
        });
        // Wait for the username input to be visible
        await this.page.waitForSelector(this.usernameInput, { state: 'visible', timeout: 5000 });
    }

    async login(username, password) {
        // Wait for fields to be ready
        await this.page.waitForSelector(this.usernameInput, { state: 'visible' });
        await this.page.fill(this.usernameInput, username);

        await this.page.waitForSelector(this.passwordInput, { state: 'visible' });
        await this.page.fill(this.passwordInput, password);

        // Click login and wait for navigation or possible error
        await Promise.all([
            this.page.waitForNavigation({ waitUntil: 'domcontentloaded' }).catch(() => {}), // catch if error prevents navigation
            this.page.click(this.loginBtn),
        ]);
    }

    async getError() {
        await this.page.waitForSelector(this.errorMsg, { state: 'visible', timeout: 5000 });
        return this.page.textContent(this.errorMsg);
    }
}

module.exports = { LoginPage };
