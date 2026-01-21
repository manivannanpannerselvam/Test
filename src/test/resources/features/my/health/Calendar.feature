@OnePulseRegression @my_calendar @OPUATRegressionMY

Feature: Verify that user can access calendar under health section

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 2 sec
    And I click the Sign in link
#    Then I verify below language options on toggle bar as per specified lbu on login page

  Scenario: login to the app with correct credentials using "Continue with Email"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen


  Scenario: User should be able to access Calendar screen
    And I wait for 3 sec
    When I clicks on Health button
    And I scroll down
    And I click on Calendar tile
    And I wait for 3 sec
    Then I verify following texts are displayed
      | ${calendar.text}  |
      | ${no.events.text} |
    And I click on events dropdown button in calendar screen
    Then I verify the following texts "Calendar events" in Screen
      | ${medicine.reminders.text} |
      | ${appointments.text}       |
      | ${vaccination.text}        |
      | ${workout.text}            |
      | ${pulse.tv.text}           |
      | ${policy.remainder.text}   |