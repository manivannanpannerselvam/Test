@PruShoppe_my_coverage @OnePulseRegression @pulseRegression @sanityTest @OPUATRegressionMY @prushoppe
Feature: Verify Pru Shoppe My Coverage functionality on one pulse App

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

  Scenario: Verify user can access his policies from Pru Shoppe My Policies screen
    And I click on pru shoppe button on the home page
    And I wait for 5 sec
    And I click on my policies tile on prushoppe screen
    And I wait for 2 sec
    And I verify following texts are displayed
      | ${myCoverage.title}                  |
      | ${myCoverage.information}            |
      | ${myCoverage.InformationDescription} |

  Scenario: Click on Link policy and verify screen to add policy number
    And I clicks on "${myCoverage.linkPolicyButton}" in app screen
    And I wait for 2 sec
    And I hide one pulse app mobile keyboard
    And I verify following texts are displayed
      | ${myCoverage.policyNumber.title}        |
      | ${myCoverage.policyNumber.description}  |
      | ${myCoverage.policyNumber.description1} |

  Scenario: Verify the error message when the Policy Number is blank
    Then I click on policy number save button on my policies screen
    Then I click on policy number save button on my policies screen
#    When I click on "${myCoverage.policyNumber.saveButton}" button on app
#    When I click on "${myCoverage.policyNumber.saveButton}" button on app
    Then I verify following texts are displayed
      | ${myCoverage.policyNumber.errorMessage} |

  Scenario: Verify the error message when the Policy Number is invalid or incorrect
    When I enter "1234" as the Policy number
    And I hide one pulse app mobile keyboard
    Then I click on policy number save button on my policies screen
    And I wait for 2 sec
    Then I verify following texts are displayed
      | ${myCoverage.policyNumber.errorMessage} |

  Scenario: Verify the error message when the Cancel Button
    Then I click on policy number cancel button on my policies screen
    Then user should be landed to "Home" screen
