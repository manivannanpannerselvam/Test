@my_challenges @pulse_sg @pulse_regression @OPUATRegressionMY @Sanity @pulse_my @OPUATRegressionSG
Feature: Verify  My Challenges on One Pulse App

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And Logout of pulse app if user is logged in
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 3 sec
    And I click the Sign in link

  Scenario: User should be able to login on app with correct credentials using "Continue with Email"
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${login.password} |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify My Challenges texts
    And I click on My Challenges tile on one pulse app
    And I verify following texts are displayed
      | ${my.challenges.text}      |
      | ${do.not.have.challenges}  |
      | ${challenge.getstarted}    |
#      | ${my.challenges.text}     |
      | ${do.not.have.challenges} |
#      | ${challenge.getstarted}   |
    And I verify the following texts "My challenges" in Screen
      | ${all.challenges.text}     |
#
  Scenario: Click on All challenges and and verify texts
    And I clicks on "${all.challenges.text}" in app screen
    And I verify the following texts "My challenges" in Screen
      | ${my.challenges.text}  |
      | ${all.challenges.text} |
    And I verify following texts are displayed
   #   | ${not.connected.wearable}  |
      | ${no.challenges.available} |
      | ${notify.challenge}        |
    And I clicks on "${back.home}" in app screen
