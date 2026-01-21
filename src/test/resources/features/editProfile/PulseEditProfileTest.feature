@PulseEditProfile @OnepulseRegression @pulseRegression @OPUATRegressionSG @OPUATRegressionMY

Feature: Verify Edit Profile functionality on Pulse Health & Wealth app

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${onepulse.login.edit.profile}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 5 sec
    And I click the Sign in link

  Scenario: login to the app with correct credentials using "Continue with Email"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | ${pulse.edit}  |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify User should be able to navigate to Edit profile screen
    Given user navigate to account page
    And user click on Edit profile link
    Then I wait for 5 sec

  Scenario: Verify User should be able to change the profile picture in edit profile screen
    Then I give manage profile camera permission
    Then I take picture from Camera

  Scenario: Verify the email,country code and COR fields are non-editable in edit profile screen
    And verify email field is non-editable
    And verify country code field is non-editable and country code is "${country.code}"
    And verify country of Residence is "${country.name}" and non-editable

  Scenario: Verify user can able to change the details in edit profile screen
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign value to following variables
      | First Name | Automation-${RANDOM_NUMBER} |
      | Last Name  | Testing-${RANDOM_NUMBER}    |
    Then I update following profile details in edit profile screen
      | FirstName | ${First Name} |
      | LastName  | ${Last Name}  |
#      | PhoneNumber | 81069586                    |
#      | Address     | Singapore                   |
#      | PostalCode  | 576612                      |
#      | DOB         | 13-January-2003             |
    And I click on update button in edit profile screen

  Scenario: Verify Details updated during pulse profile registration should be reflected in edit profile screen
    Given user click on Edit profile link
    Then I verify following values in edit profile screen
      | FirstName   | ${First Name}                  |
      | LastName    | ${Last Name}                   |
      | Email       | ${onepulse.login.edit.profile} |
      | Gender      | ${pulse.edit.gender}           |
      | PhoneNumber | ${pulse.edit.number}           |

  Scenario: verify the user details should be correctly on babylon screen
    Given I navigate to Home page from edit profile screen
    Then I navigate to Babylon health Assessment and Accept TermsAndCondition
    Then I wait for 2 sec
    Then I verify the default values in babylon registration page is updated as below
      | Gender    | ${pulse.edit.gender}           |
      | FirstName | ${First Name}                  |
      | LastName  | ${Last Name}                   |
      | Email     | ${onepulse.login.edit.profile} |
    And verify email field is non-editable
    And verify country of Residence is "${country.name}" and non-editable

  Scenario: navigate back to health screen
    Given I navigate to health page from babylon registration screen
    And I wait for 5 sec
#    Issue wih Malaysia Doc on call
  @ignore
  Scenario: Verify User should not be able to edit email and country of residence fields on myDoc registration page once the user submitted their gender and DOB in edit profile
    Given I navigate to MyDoc registration screen
    Then I verify the default values in myDoc registration page is updated as below
      | FirstName | ${First Name}                  |
      | LastName  | ${Last Name}                   |
      | Email     | ${onepulse.login.edit.profile} |
    And verify email field is non-editable
    And verify country of Residence is "${country.name}" and non-editable

