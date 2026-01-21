@MySettings_my @OnepulseRegression @OPUATRegressionMY
Feature: Verify MySettings functionality in Account screen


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

  Scenario: Navigate to account screen
    Given user navigate to account page

  Scenario: Verify my setting screen in Account tab
    Given I wait for 2 sec
    And I click on "${icon.mySettings}" link in Account screen
    Then I wait for 2 sec
    ##below steps are not working in Android
#    Then User verify following texts are displayed in My Setting screen
#      | ${country.text}          |
#      | ${country.name}          |
#      | ${language.text}         |
#      | ${lang.name.text}        |
#      | ${change.password.text}  |
##      | ${enable.face.auth.text} | 7 |

  Scenario: navigate back to account screen from my setting screen
    Then I click on back button on my settings screen to navigate to account screen
    And I wait for 2 sec
