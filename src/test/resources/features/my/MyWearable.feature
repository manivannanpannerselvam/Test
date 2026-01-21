@myWearables_my @OnepulseRegression @pulseRegression @OPUATRegressionMY

Feature: Verify My wearable functionality via fitness tab on Pulse Health & Wealth app
## fitness tab is not available in ios device
  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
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
    When User clicks on Fitness tab
    Then I verify My Wearables tile on Fitness screen
      | ${fitness.myWearables}             |
      | ${fitness.myWearables.description} |
    When I click on Connect Now button on Fitness screen
    Then I verify following text are displayed under My Wearables screen
      | ${wearables.title}       |
      | ${wearables.subTitle}    |
      | ${wearables.description} |
      | ${wearables.fitbit}      |
      | ${wearables.garmin}      |
      | ${wearables.googleFit}   |