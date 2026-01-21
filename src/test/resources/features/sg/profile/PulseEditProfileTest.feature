@PulseEditProfile @OnepulseRegression @pulseRegression @OPUATRegressionSG @ignore

Feature: Verify Edit Profile functionality on Pulse Health & Wealth app


  Scenario: Verify User should be able to navigate to Edit profile screen and should be able to change the profile on app
    Given User has pulse app
    And I assign "${onepulse.login.edit.profile}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | ${pulse.edit}      |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen
    Then user navigate to account page
    And user click on Edit profile link
    Then I wait for 5 sec
    Then user navigate to edit profile screen
#  #For temporary to avoid the pulse mate pop up
#    Scenario: Verify Details updated during pulse profile registration should be reflected in edit profile screen
#   Then I verify the default values in pulse profile is updated as below
#     | FirstName   | My Profile workflow |
#     | LastName    | Automation          |
#     | Gender      | Select              |
#     | PhoneNumber | Phone Number        |
#     | Address     | Address             |

#    This scenario might fail in some devices due to locator identifying issue- Take photo OK button
  Scenario: Verify User should be able to change the profile picture in edit profile screen
    Then I give manage profile camera permission
    Then I take picture from Camera


  Scenario: Verify user can able to change the details in edit profile screen
    Then change personal details
      | FirstName   | Automation       |
      | LastName    | Testing          |
      | PhoneNumber | 81069586         |
      | Address     | Singapore        |
      | PostalCode  | 576612           |
      | DOB         | 13-January-2003  |
  #And I assign date of birth into variable "DATE_OF_BIRTH"
  #And click on save button

  Scenario: Verify the email and COR fields are non-editable in edit profile screen
    And verify email field is non-editable
    And verify country of Residence is Singapore
    And click on save button
    Then I wait for 5 sec
    And I click "${accounts.back.button}" button on the app


  Scenario: Verify User should be able to see the registration required pop up if user not completed MyDoc Registration
    When I navigate to medical records screen
    And I verify following texts are displayed
      | Registration Required  |
      | You are currently not registered. Please register yourself before continuing.|
    Then I verify following buttons are displayed
      | LATER         |
      | REGISTER NOW  |
    Then I proceed with register now button


  Scenario: Verify User should not be able to edit Gender and DOB fields on myDoc registration page once the user submitted their gender and DOB in edit profile
    Then I wait for 5 sec
    Then user verify the following texts are displayed on "Online Consultation" registration page
      |Online Consultation      |
    And verify Gender field should not be editable in mydoc Registration Screen
    And verify DOB field should not be editable in mydoc Registration Screen


#      This scenario might fail in some devices due to locator identifying issue- Take photo OK button
  Scenario: Verify User should be able to update NRIC number & upload NRIC Image in Online Consultation screen
    Then I enter the mandatory fields "${NRIC}"
    Then I wait for 5 sec
    Then I verify the "${phonenumber}" and proceed with "${otp}" for already registered user

#
#  Scenario: Verify user can able to change the phone number details in edit profile screen
#    Then change personal details
#      | FirstName   | Automation       |
#      | LastName    | Testing          |
#      | PhoneNumber | 98066613         |
#      | Address     | Singapore        |
#      | PostalCode  | 576612           |
#      | DOB         | 13-January-2003  |
#
#    And I click on Proceed button
#
#
#  Scenario: Verify user should be able to see the OTP Verification Screen
#    And I verify following texts are displayed
#      |OTP Verification                                             |
#      |Didn't receive the code?                                     |
#      |Cancel                                                       |
#      |Continue                                                     |
#    And I enter the "${profile.otp.text}" value on "${change.mobile.number.otp}" one pulse screen
#    Then I wait for 5 sec
#    And I click "${accounts.back.button}" button on the app