@FitnessTracker @OnepulseRegression @pulseRegression

Feature: Verify My wearable functionality via fitness tab on Pulse Health & Wealth app

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 5 sec
    And I click the Sign in link

  Scenario: login to the app with correct credentials using "Continue with Email"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${login.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify the user can access My Wearables via Fitness
    Then user navigate to account page
    When User clicks on my wearable option
    And I verify following texts are displayed
    |${fitness.tracker.text}|
    |${connect.devices.text}|
    |${lets.go.text}        |
    |${fitbit.text}         |
    |${garmin.text}         |
    And I verify apple health activation success screen
    |${apple.health.text}   |
    |${support.apple.text}  |

  Scenario: Verify the user can activate Apple Health
    Then verify user can able to activate apple health
    And I verify apple health activation success screen
    |${your.activity.text}            |
    |${support.apple.text}            |
    Then I navigate to activation screen

  Scenario: Verify the user can activate Fitbit
    Then verify user can able to activate fitbit

  Scenario: Verify the user can activate Garmin
    Then verify user can able to activate garmin

  Scenario: Verify the user can activate google fit
    Then verify user can able to activate google fit
    And I verify following texts are displayed
      |${your.activity.text}         |

