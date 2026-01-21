@OnePulseRegression @iOSdropDownTest @goutBuster @OPUATRegressionMY @ignore
  
Feature: Verify that user can access Gout Buster feature

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 10 sec
    Then I change the language as required on registration page
    And I click the Sign in link
    Then I verify below language options on toggle bar as per specified lbu on login page

  Scenario: login to the app with correct credentials using "Continue with Email"
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen
    When I clicks on Health button

    
  Scenario: User should be able to access Gout Buster screen
    And I clicks on Gout Buster button
    Then User verify following texts are displayed in Gout Buster screen
      |${goutBuster.title}|
      |${goutBuster.membership}|
      |${goutBuster.nextButton}|
    And I click on "Back" button on Gout Buster