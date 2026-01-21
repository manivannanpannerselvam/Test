@onepulseLoginsgg @OnepulseRegression @pulseRegression @sanityTest @OPUATRegressionSG @OPUATRegressionMY

  @ignore
Feature: Verify login functionality

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
#    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
 #   And user click on "CONTINUE WITH EMAIL" with Email button
    And I click the Sign in link
#    Then I change the country as required on registration page
#    Then I wait for 5 sec
#  #  Then I change the language as required on registration page
#    And I click the Sign in link
#    Then I verify below language options on toggle bar as per specified lbu on login page
#
#  Scenario: login to the app with correct credentials using "Continue with Email"
#    Given I select the language option on toggle bar as required on login page
#    When user enters credentials
#      | UserName | ${PULSE_EMAIL}    |
#      | Password | ${login.password} |
#    And User clicks on signin button
#    And I wait for 5 sec
#    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
#    Then user should be landed to "Home" screen
#
#  Scenario: Verify the Invalid Email id in login screen using "Continue with Email"
#    Given User has pulse app
#    Then I wait for 2 sec
#    And user click on "CONTINUE WITH EMAIL" with Email button
#    Then I change the country as required on registration page
#    Then I wait for 5 sec
# #   Then I change the language as required on registration page
#    And I click the Sign in link
#    And I select the language option on toggle bar as required on login page
#    When user enters credentials
#      | UserName | t@gmai   |
#      | Password | Pas$1234 |
#    And I scroll down
#    And User clicks on signin button
#    ## need to check validation message
#    Then verify invalid email message "Email is required"
##    Then verify invalid email message "E-mail is invalid"
#    Then User clicks on Forgot Password button
#    Then enter the email to request the new password
#      | Email | t@gmai |
#    Then User clicks on Send button
#    Then verify invalid email message "${email.invalid.text}"
#
#  Scenario: Verify the User not registerd email in login screen using "Continue with Email"
#    Given I generate random number and assign to variable "RANDOM_NUMBER"
#    And I assign value to following variables
#      | USER_NAME     | taf-${RANDOM_NUMBER}@mailinator.com |
#      | USER_PASSWORD | Pas$1234                            |
#    Given User has pulse app
#    And user click on "CONTINUE WITH EMAIL" with Email button
#    Then I change the country as required on registration page
#    Then I wait for 5 sec
# #   Then I change the language as required on registration page
#    And I click the Sign in link
#    And I select the language option on toggle bar as required on login page
#    When user enters credentials
#      | UserName | ${USER_NAME}     |
#      | Password | ${USER_PASSWORD} |
#    And I scroll down
#    And User clicks on signin button
#    Then verify invalid email message "${invalid.credential.message}"
#    Then User clicks on Forgot Password button
#    Then enter the email to request the new password
#      | Email | ${USER_NAME} |
#    Then User clicks on Send button
#    Then verify invalid email message "${invalid.credential.message}"
#
  Scenario: User should be able to retrieve the reset password using forget password link
    And I assign "${forgot.password.email.id}" to variable "PULSE_EMAIL"
#    Then enter the email to request the new password
#      | Email | ${PULSE_EMAIL} |
#    Then User clicks on Send button
#    Then I wait for 10 sec
#    And I read the otp for emailid "${PULSE_EMAIL}" using mailsac api and store into a variable "EMAIL_OTP"
##    Then I wait for 30 sec
##    Given I create connection for api service
##    And I set endpoint url for reading email as "https://mailsac.com/api/addresses/${PULSE_EMAIL}/messages/"
##    And I send request to "get" the otp with "https://mailsac.com/api/raw/${PULSE_EMAIL}/" stored into variable "EMAIL_OTP"
    Then I enter "${EMAIL_OTP}" reset code
#    Then I wait for 7 sec
#    ## password reset success message is not displaying in ios build
#    Then Verify message: "${password.reset.success.text}" for Reset Password
#
#  Scenario: Verify Account should be locked after entering more than 7 times incorrect passwords
#    Given I generate random number and assign to variable "RANDOM_NUMBER"
#    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
#    And User has pulse app
#    Then I wait for 2 sec
#    And user click on "CONTINUE WITH EMAIL" with Email button
#    Then I change the country as required on registration page
#    Then I wait for 5 sec
#    Then I navigate to pulse registration page and select the lang on toggle bar then click on continue with email button
#    Then I wait for 2 sec
#    When user enters registration details
#      | FirstName | testAutomation |
#      | LastName  | testAutomation |
#      | Email     | ${PULSE_EMAIL} |
#      | Password  | Pas$1234       |
#    And taps on continue "Sign_Up" button
#    Then I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
#    Then I wait for 10 sec
##    Then I click skip button
#    Then I wait for 5 sec
#    And I enter the "mobile number" in welcome to pulse
#      | mobileNumber | ${registration.mobile.number} |
#    And I click the continue button
#    And I choose my wellness goals under wellness plan screen
#    And I click the continue button
#    And I click the date in Date of Birth field
#    And I click the Done icon
#    And I click the continue button
#    And I select the  Male icon
#    And I click the continue button
#    Then I wait for 5 sec
#  #  And I enter my height and weight details
#    And I click the continue button
#    And I click on Calculate BMI button
#    And I click the continue button
#    And I select the "How active are you?" in doing exercise
#    And I click the continue button
#    And I select my favorite food dietary
#    And I click the continue button
#    And I answer as "Yes" to "Any Food allergies?"
#    And I click the continue button
#    Then I wait for 3 sec
#    And I verify that "Tracking your activity is trending" is displayed
#    And I click the continue button
#    And I see that "Welcome to Pulse" text is displayed
#    And I click the continue button
#    And I see that fitness subscription exclusive offers screen is displayed
#    And I click on close icon
#    And I enter NRIC number last 4 digits "122F"
#   # And I click the continue button
#    Then I click skip buttons
#    Then user should be landed to "Home" screen
#    And I click the Account icon in Home screen
#    And I click the sign out from pulse app
#    Then I wait for 2 sec
#    Then I enter invalid password on login screen and verify the error message
#      | Pas$123##${invalid.credential.message} |
#      | Pas$123##${invalid.credential.message} |
#      | Pas$123##${invalid.credential.message} |
#      | Pas$123##${invalid.credential.message} |
#      | Pas$123##${invalid.credential.message} |
#      | Pas$123##${invalid.credential.message} |
#      | Pas$123##${invalid.credential.message} |
#      | Pas$123##${account.locked.message}     |
#
#
#  Scenario: Verify the Login Functionality using "Continue with Google"
#    Given User has pulse app
#    And user click on "CONTINUE WITH GOOGLE" with Google button
#    And click the continue button in login screen
#    And I click the "Email"  in Continue with Gmail
#      | Emailid  | ${facebook.text} |
#      | Password | Pulse@123        |
#    Then I wait for 5 sec
#    Then user should be landed to "Home" screen
#
#    Scenario: Verify the Login Functionality using "Continue with Facebook"
#      Given User has pulse app
#      And user click on "CONTINUE WITH Facebook" with Facebook button
#      And click the continue button in facebook screen
#      And I click the "Email"  in Continue with Facebook
#        | Emailid  | ${emailid.text} |
#        | Password | ${password.texts}  |
#      Then I wait for 8 sec
#      Then user should be landed to "Home" screen
#
