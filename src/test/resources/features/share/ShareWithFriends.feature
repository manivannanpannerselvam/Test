@OnepulseRegression @SharewithfriendsE2E @pulseRegression @OPUATRegressionSG @OPUATRegressionMY

Feature: Verify share with friends functionality in onepulse app

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And Logout of pulse app if user is logged in
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 2 sec
    And I click the Sign in link


  Scenario: login to the app with correct credentials using "Continue with Email"
    And I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${login.password} |
    And User clicks on signin button
    And I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen


  Scenario: Verify User should be able to share the link with Whatsapp
    Then I verify the share with friends links

  Scenario: Verify User should be able to share the link with Contacts app
    Then I verify the contacts share icon

  Scenario: Verify User should be able to share the link with Messenger app
    Then I verify the fb messenger share icon

  Scenario: Verify User should be able to share the link with Viber app
    Then I verify the Viber share icon

  Scenario: Verify User should be able to share the link with Line app
    Then I verify the Line share icon

