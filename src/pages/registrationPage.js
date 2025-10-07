// pages/registrationPage.js

class RegistrationPage {
    constructor(page) {
        this.page = page;

        // Selectors for the registration form fields
        this.selectors = {
            firstName: '#customer\\.firstName',
            lastName: '#customer\\.lastName',
            address: '#customer\\.address\\.street',
            city: '#customer\\.address\\.city',
            state: '#customer\\.address\\.state',
            zip: '#customer\\.address\\.zipCode',
            phone: '#customer\\.phoneNumber',
            ssn: '#customer\\.ssn',
            username: '#customer\\.username',
            password: '#customer\\.password',
            confirmPassword: '#repeatedPassword',
            registerButton: 'input[value="Register"]'
        };

        // Store registered credentials
        this.registeredUsername = null;
        this.registeredPassword = null;
    }

    // Fill registration form with user data
    async fillForm(userData) {
        await this.page.fill(this.selectors.firstName, userData.firstName);
        await this.page.fill(this.selectors.lastName, userData.lastName);
        await this.page.fill(this.selectors.address, userData.address);
        await this.page.fill(this.selectors.city, userData.city);
        await this.page.fill(this.selectors.state, userData.state);
        await this.page.fill(this.selectors.zip, userData.zip);
        await this.page.fill(this.selectors.phone, userData.phone);
        await this.page.fill(this.selectors.ssn, userData.ssn);
        await this.page.fill(this.selectors.username, userData.username);
        await this.page.fill(this.selectors.password, userData.password);
        await this.page.fill(this.selectors.confirmPassword, userData.confirmPassword);

        // Save credentials for later use
        this.registeredUsername = userData.username;
        this.registeredPassword = userData.password;
    }

    // Submit the registration form
    async submit() {
        await this.page.click(this.selectors.registerButton);
    }

    // Get the username used during registration
    getUsername() {
        return this.registeredUsername;
    }

    // Get the password used during registration
    getPassword() {
        return this.registeredPassword;
    }

    // Optional: Verify successful registration
    async isRegistrationSuccessful() {
        const successMessage = await this.page.locator('text=Your account was created successfully').isVisible();
        return successMessage;
    }
}

module.exports = { RegistrationPage };
