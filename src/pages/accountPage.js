class AccountPage {
    constructor(page) {
        this.page = page;
        this.balance =  page.locator('table tbody tr:nth-of-type(2) td:nth-of-type(2) b');
 // Update selector
        this.logoutBtn = page.locator('a[href="logout.htm"]');
    }

    async getBalance() {
        return await this.balance.textContent();
    }

    async logout() {
        await this.logoutBtn.click();
    }
}

module.exports = { AccountPage };
