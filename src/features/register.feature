Feature: User Registration, Login, and Account Balance Display

  Background:
    Given I open ParaBank homepage
    When I click on the Register link

  Scenario: Register with valid details and check account balance
    When I register a new user with details:
      | firstName       | John1         |
      | lastName        | Doe          |
      | address         | 123 Main St  |
      | city            | New York     |
      | state           | NY           |
      | zip             | 10001        |
      | phone           | 9876543210   |
      | ssn             | 123-45-6789  |
      | username        | johndoe1-0  |
      | password        | Test@123     |
      | confirmPassword | Test@123     |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with minimum length password
    When I register a new user with details:
      | firstName       | John 2        |
      | lastName        | Doe          |
      | address         | 123 Main St  |
      | city            | NYC          |
      | state           | NY           |
      | zip             | 10001        |
      | phone           | 9876543210   |
      | ssn             | 123-45-6789  |
      | username        | minpa  |
      | password        | Abc123       |
      | confirmPassword | Abc123       |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with max characters in names
    When I register a new user with details:
      | firstName       | AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA |
      | lastName        | BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB |
      | address         | 123 Main St  |
      | city            | CityName     |
      | state           | ST           |
      | zip             | 12345        |
      | phone           | 9876543210   |
      | ssn             | 123-45-6789  |
      | username        | maxcharur  |
      | password        | Test@123     |
      | confirmPassword | Test@123     |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with alphanumeric username
    When I register a new user with details:
      | firstName       | John 3        |
      | lastName        | Doe          |
      | address         | 123 Main St  |
      | city            | New York     |
      | state           | NY           |
      | zip             | 10001        |
      | phone           | 9876543210   |
      | ssn             | 123-45-6789  |
      | username        | user1288873      |
      | password        | Test@123     |
      | confirmPassword | Test@123     |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with special character password
    When I register a new user with details:
      | firstName       | John 4        |
      | lastName        | Doe          |
      | address         | 123 Main St  |
      | city            | New York     |
      | state           | NY           |
      | zip             | 10001        |
      | phone           | 9876543210   |
      | ssn             | 123-45-6789  |
      | username        | specialps1  |
      | password        | Pass@123     |
      | confirmPassword | Pass@123     |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with apartment address format
    When I register a new user with details:
      | firstName       | Jane   5       |
      | lastName        | Smith         |
      | address         | 456 Oak Ave Apt 4B |
      | city            | Los Angeles   |
      | state           | CA            |
      | zip             | 90210         |
      | phone           | 9876543211    |
      | ssn             | 987-65-4321   |
      | username        | janesmit562  |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with PO Box address
    When I register a new user with details:
      | firstName       | Robert        |
      | lastName        | Brown         |
      | address         | PO Box 1234   |
      | city            | Chicago       |
      | state           | IL            |
      | zip             | 60601         |
      | phone           | 9876543212    |
      | ssn             | 456-78-9012   |
      | username        | robertbrown78 |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with hyphenated last name
    When I register a new user with details:
      | firstName       | Maria         |
      | lastName        | Garcia-Lopez  |
      | address         | 789 Pine St   |
      | city            | Miami         |
      | state           | FL            |
      | zip             | 33101         |
      | phone           | 9876543213    |
      | ssn             | 789-12-3456   |
      | username        | mgarcialopez  |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with middle initial
    When I register a new user with details:
      | firstName       | James T       |
      | lastName        | Kirk          |
      | address         | 101 Enterprise St |
      | city            | Riverside     |
      | state           | IA            |
      | zip             | 52327         |
      | phone           | 9876543214    |
      | ssn             | 111-22-3333   |
      | username        | captainkirk   |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with extended zip code
    When I register a new user with details:
      | firstName       | Sarah         |
      | lastName        | Johnson       |
      | address         | 246 Maple Dr  |
      | city            | Houston       |
      | state           | TX            |
      | zip             | 77001-1234    |
      | phone           | 9876543215    |
      | ssn             | 222-33-4444   |
      | username        | sjohnson246   |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with phone number containing parentheses and hyphens
    When I register a new user with details:
      | firstName       | David         |
      | lastName        | Wilson        |
      | address         | 135 Cedar Ln  |
      | city            | Phoenix       |
      | state           | AZ            |
      | zip             | 85001         |
      | phone           | (987) 654-3216|
      | ssn             | 333-44-5555   |
      | username        | dwilson135    |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with complex strong password
    When I register a new user with details:
      | firstName       | Emily         |
      | lastName        | Chen          |
      | address         | 369 Birch Rd  |
      | city            | Seattle       |
      | state           | WA            |
      | zip             | 98101         |
      | phone           | 9876543217    |
      | ssn             | 444-55-6666   |
      | username        | echen369      |
      | password        | P@ssw0rd!2024 |
      | confirmPassword | P@ssw0rd!2024 |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with email format username
    When I register a new user with details:
      | firstName       | Michael       |
      | lastName        | Taylor        |
      | address         | 753 Spruce Ave|
      | city            | Denver        |
      | state           | CO            |
      | zip             | 80201         |
      | phone           | 9876543218    |
      | ssn             | 555-66-7777   |
      | username        | mtaylor@test  |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with single character first name
    When I register a new user with details:
      | firstName       | A             |
      | lastName        | Nguyen        |
      | address         | 852 Walnut St |
      | city            | Atlanta       |
      | state           | GA            |
      | zip             | 30301         |
      | phone           | 9876543219    |
      | ssn             | 666-77-8888   |
      | username        | anguyen852    |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance


  Scenario: Register with numeric street name
    When I register a new user with details:
      | firstName       | Thomas        |
      | lastName        | Rodriguez     |
      | address         | 100 1st Street|
      | city            | Dallas        |
      | state           | TX            |
      | zip             | 75201         |
      | phone           | 9876543220    |
      | ssn             | 777-88-9999   |
      | username        | trodriguez100 |
      | password        | Test@123      |
      | confirmPassword | Test@123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with valid details and check account balance
    When I register a new user with details:
      | firstName       | John         |
      | lastName        | Doe          |
      | address         | 123 Main St  |
      | city            | New York     |
      | state           | NY           |
      | zip             | 10001        |
      | phone           | 9876543210   |
      | ssn             | 123-45-6789  |
      | username        | johndoe123   |
      | password        | Test@123     |
      | confirmPassword | Test@123     |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with minimum length password
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NYC         |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | minpassuser |
      | password        | Abc123      |
      | confirmPassword | Abc123      |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with maximum allowed characters in name fields
    When I register a new user with details:
      | firstName       | AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA |
      | lastName        | BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB |
      | address         | 123 Main St |
      | city            | CityName    |
      | state           | ST          |
      | zip             | 12345       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | maxcharuser |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with alphanumeric username
    When I register a new user with details:
      | firstName       | John       |
      | lastName        | Doe        |
      | address         | 123 Main St|
      | city            | New York  |
      | state           | NY        |
      | zip             | 10001     |
      | phone           | 9876543210|
      | ssn             | 123-45-6789|
      | username        | user123   |
      | password        | Test@123  |
      | confirmPassword | Test@123  |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with special character password
    When I register a new user with details:
      | firstName       | John       |
      | lastName        | Doe        |
      | address         | 123 Main St|
      | city            | New York  |
      | state           | NY        |
      | zip             | 10001     |
      | phone           | 9876543210|
      | ssn             | 123-45-6789|
      | username        | specialpass|
      | password        | Pass@123  |
      | confirmPassword | Pass@123  |
    Then I logout from ParaBank
    When I login with registered credentials
    Then I should see and print the account balance

  Scenario: Register with missing First Name
    When I register a new user with details:
      | firstName       |             |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | nofnameuser |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'First Name is required.'

  Scenario: Register with invalid Zip Code (non-numeric)
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | ABC12       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | badzip      |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'Invalid Zip Code.'

  Scenario: Register with invalid SSN format
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 12-3456     |
      | username        | badssn      |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'Invalid SSN format.'

  Scenario: Register with password mismatch
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | mismatchuser|
      | password        | Test@123    |
      | confirmPassword | Test@124    |
    Then I should see error 'Passwords do not match.'

  Scenario: Register with existing username
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | johndoe123  |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'Username already exists.'

  Scenario: Register with invalid phone number (too short)
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 12345       |
      | ssn             | 123-45-6789 |
      | username        | shortphone  |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'Phone number must be 10 digits.'

  Scenario: Register with all fields empty
    When I register a new user with details:
      | firstName       |             |
      | lastName        |             |
      | address         |             |
      | city            |             |
      | state           |             |
      | zip             |             |
      | phone           |             |
      | ssn             |             |
      | username        |             |
      | password        |             |
      | confirmPassword |             |
    Then I should see validation errors for all fields

  Scenario: Register with special chars in name
    When I register a new user with details:
      | firstName       | @John!      |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | specialchar |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'Invalid characters in name.'

  Scenario: Register with numeric-only username
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | 123456      |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'Invalid username format.'

  Scenario: Register with invalid City/State
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | 123         |
      | state           | 456         |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | badcity     |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'City/State must contain alphabets only.'

  Scenario: Register with weak password (no special char)
    When I register a new user with details:
      | firstName       | John       |
      | lastName        | Doe        |
      | address         | 123 Main St|
      | city            | NY         |
      | state           | NY         |
      | zip             | 10001      |
      | phone           | 9876543210|
      | ssn             | 123-45-6789|
      | username        | weakpass   |
      | password        | Test1234   |
      | confirmPassword | Test1234   |
    Then I should see error 'Password must include a special character.'

  Scenario: Register with too short password
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | shortpass   |
      | password        | Ab1         |
      | confirmPassword | Ab1         |
    Then I should see error 'Password too short.'

 Scenario: Register with password containing only lowercase letters
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | weakpass2   |
      | password        | password    |
      | confirmPassword | password    |
    Then I should see error 'Password must include uppercase, lowercase, number and special character.'

  Scenario: Register with username containing special characters
    When I register a new user with details:
      | firstName       | John        |
      | lastName        | Doe         |
      | address         | 123 Main St |
      | city            | NY          |
      | state           | NY          |
      | zip             | 10001       |
      | phone           | 9876543210  |
      | ssn             | 123-45-6789 |
      | username        | user@name!  |
      | password        | Test@123    |
      | confirmPassword | Test@123    |
    Then I should see error 'Username cannot contain special characters.'