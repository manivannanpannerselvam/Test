@babylonreg_refactor

Feature: Verify Babylon Registration functionality on Onepluse app

  @OnePulseRegression
  Scenario: Verify Babylon Terms and Condition Message
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And User has pulse app
    Then I wait for 2 sec
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 2 sec
    Then I navigate to pulse registration page and select the lang on toggle bar then click on continue with email button
    Then I wait for 2 sec
    When user enters registration details
      | FirstName | testAutomation |
      | LastName  | testAutomation |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 10 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | ${registration.mobile.number} |
    And I click the continue button
    And I choose my wellness goals under wellness plan screen
    And I click the continue button
    And I click the date in Date of Birth field
    And I click the Done icon
    And I click the continue button
    And I select the  Male icon
    And I click the continue button
    And I enter my height and weight details
    And I click on Calculate BMI button
    And I click the continue button
    And I select the "How active are you?" in doing exercise
    And I click the continue button
    And I select my favorite food dietary
    And I click the continue button
    And I answer as "Yes" to "Any Food allergies?"
    And I click the continue button
    And I verify that "Tracking your activity is trending" is displayed
    And I click on connect Later button
#    And I click the continue button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    Then I click skip buttons
    Then user should be landed to "Home" screen
    Then I wait for 4 sec

  Scenario: Verify Babylon Terms and Conditions text
    Then I navigate to Babylon Page and verify TermsAndCondition text


  Scenario: User should be able to register on Onepulse app with correct credentials and initial set up should be shown
    Given User has pulse app
    #And user click on "CONTINUE WITH EMAIL" with Email button
    When I navigate to login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL} |
      | Password | Pas$1234       |
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 10 sec
    Then I navigate to Babylon Page and Accept TermsAndCondition
    Then I enter babylon registration details
      | FirstName | Pulsetest  |
      | LastName  | QA test    |
      | Gender    | Male       |
      | DOB       | 13-11-1984 |
    Then I confirm the registration
    Then I wait for 5 sec
    Then I close the babylon Screen


  Scenario:
  1)Verify User should not be able to edit Gender and DOB fields on pulse edit page once the user submitted their gender and DOB in babylon registration page
  2)Verify User should be able to save the changes in edit profile
  3)Verify User Details updated during Babylon registration should be reflected in edit profile
    Given User has pulse app
   # And user click on "CONTINUE WITH EMAIL" with Email button
    When I navigate to login page
    And I assign "pulse13111039316@mailsac.com" to variable "PULSE_EMAIL"
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL} |
      | Password | Pas$1234       |
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    And user click on Account button
    And user click on Edit profile link
    And I wait for 5 sec
    Then I verify the default values in pulse profile is updated as below
      | Gender | Male |
#      | FirstName | Pulsetest |
#      | LastName  | QA test   |
    Then change personal details
      | FirstName  | Pulse     |
      | LastName   | QA        |
     # | PhoneNumber | 88888888  |
      | Address    | Singapore |
      | PostalCode | 576612    |
    And click on save button
    Then I sign out from pulse app

  @OnePulseRegression
  Scenario: verify there should be no chat history for new user on Babylon symptom checker screen
    Given User has pulse app
  #  And user click on "CONTINUE WITH EMAIL" with Email button
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    When I navigate to login page
    And I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    When I navigate to Health Page and check symptoms
    Then I click on view chat history
    And verify user is landed to Babylon Chat History Screen
    Then I verify the chat history is "present"
    And I close the babylon chat history logs screen
    And I click on Symptoms edit field
    And I click on back button in Symptoms screen
    Then I click on view chat history
    And I move back to home screen from view chat history screen
    Then I sign out from pulse app


  Scenario:Validate the error message when user inputs invalid value babylon registration page
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName | testAutomation |
      | LastName  | testAutomation |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 2 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | ${registration.mobile.number} |
    And I click the continue button
    And I choose my wellness goals under wellness plan screen
    And I click the continue button
    And I click the date in Date of Birth field
    And I click the Done icon
    And I click the continue button
    And I select the  Male icon
    And I click the continue button
    And I enter my height and weight details
    And I click on Calculate BMI button
    And I click the continue button
    And I select the "How active are you?" in doing exercise
    And I click the continue button
    And I select my favorite food dietary
    And I click the continue button
    And I answer as "Yes" to "Any Food allergies?"
    And I click the continue button
    And I verify that "Tracking your activity is trending" is displayed
    And I click on connect Later button
#    And I click the continue button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    Then I click skip buttons
    Then user should be landed to "Home" screen
    Then I wait for 4 sec
    Then I navigate to Babylon Page and Accept TermsAndCondition
    And  I cleared Firstname and Lastname Text field
    And I confirm the registration
    Then I verify an error message should be displayed to correct the invalid field values
      | First Name / Given Name | First Name / Given Name is required |
      | Last Name / Family Name | Last Name / Family Name is required |
      | Gender                  | Gender is required                  |
    Then I enter babylon registration details
      | FirstName | Pulse_QA   |
      | LastName  | Last_Name  |
      | Gender    | Male       |
      | DOB       | 21-08-1985 |
    And I confirm the registration
#    Then I verify an error message should be displayed to correct the invalid field values
#      | First Name / Given Name | Alphabet is valid for First Name/Given Name |
#      | Last Name / Family Name | Alphabet is valid for Last Name/Family Name |