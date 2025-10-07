Feature: User Login

  Scenario: Login successfully and display account balance
    Given the login page is open
    When I login with valid credentials
    Then account overview is displayed
    And the balance is visible
    When I logout and wait for 1 minute

  Scenario: Login with case-insensitive username
    Given the login page is open
    When I login with uppercase username
    Then login should succeed

  Scenario: Login with incorrect password
    Given the login page is open
    When I login with incorrect password
    Then error message 'The username and password could not be verified.' should appear

  Scenario: Login with unregistered username
    Given the login page is open
    When I login with unregistered username
    Then error message 'User not found.' should appear

  Scenario: Login with blank username
    Given the login page is open
    When I login with blank username
    Then error message 'Username is required.' should appear

  Scenario: Logout successfully
    Given user is logged in
    When I logout
    Then I should be redirected to login page
