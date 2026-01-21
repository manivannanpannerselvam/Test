@Legalandprivacy_my @OnepulseRegression @pulseRegression @OPUATRegressionMY

Feature: Verify legal and legacy on One pulse App

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${pulse.legal.privacy.login.id}" to variable "PULSE_EMAIL"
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

  Scenario: Verify the Legacy and Privacy should be displayed
    And I click the Legacy and Privacy in Account screen
    Then I verify following texts are displayed in terms and condition screen
      | ${Terms.conditions.text} |
      | ${icon.privacyNotice}    |
      | ${icon.regulatory}       |
      | ${app.version.text}      |

  Scenario: Verify the Terms and condition screen should be displayed
    And I click on "${Terms.conditions.text}" link in Account screen
    And I click the pulse icon in Account screen
    And I click the Back icon in pulse screen
    And I click the Back icon in Terms and conditions screen

  Scenario: Verify the Privacy screen should be displayed
    And I click the Privacy icon in legal screen
    And I click the pulse icon in Account screen
    And I click the Back icon in pulse screen
    And I click the Back icon in Privacy Notice
#
  Scenario: Verify the Regulator screen should be displayed
    Given I wait for 2 sec
    And I click the Regulatory icon in legal screen
    And I click the Babylons  icon in Account screen
    Then I verify following texts are displayed in terms and condition screen
      | ${clinicalSafety.text}          |
      | ${ai.healthcare.text}           |
      | ${localisation.text}            |
      | ${privacy.date.protection.text} |
      | ${concern.reporting.text}       |






