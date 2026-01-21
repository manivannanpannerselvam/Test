

Feature: Verify Login functionality in onepulse app
  @Sanity
  Scenario: Verify User should be able to register on app using email account
    Given User has pulse app

  @deviceIdTest
  Scenario: User should be able to access Babylon from Pulse app and perform Perianal lump workflow
    Given User has pulse app
    And I assign "${Babylon.AnalLump}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}  |
      | Password | ${Password.text}       |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    And I navigate to Babylon Symptoms Page
