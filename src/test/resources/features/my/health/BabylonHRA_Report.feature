@babylon_hra_report @OPUATRegressionMY
Feature: Verify the BabyLon HRA Report - Nutrition, Body, Activity


#  User who has completed the Nutrition Assessment
  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${hra.report.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 5 sec
    And I click the Sign in link

  Scenario: login to the app with correct credentials using "Continue with Email"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}  |
      | Password | ${hra.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen
    When I clicks on Health button
    And I navigate to Babylon health Assessment and Accept TermsAndCondition


  Scenario: User should be able to access Babylon Health Risk Assessment Report
    When I click on "Report" link on digital twin screen
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.report.title}      |
      | ${babylon.hraReport.report.subTitle}   |
      | ${babylon.hraReport.report.percentage} |
      | ${babylon.hraReport.report.statement1} |
      | ${babylon.hraReport.report.statement2} |
      | ${babylon.hraReport.report.statement3} |


  Scenario: Verify the HRA Activity Report
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.summary.title}                  |
      | ${babylon.hraReport.summary.description}            |
      | ${babylon.hraReport.summary.deseaseRisk}            |
      | ${babylon.hraReport.summary.deseaseRiskDescription} |
      | ${babylon.hraReport.summary.deseaseRisk.statement1} |
      | ${babylon.hraReport.summary.deseaseRisk.statement2} |
      | ${babylon.hraReport.summary.deseaseRisk.statement3} |
      | ${babylon.hraReport.summary.organ.title}            |
      | ${babylon.hraReport.summary.organDescription}       |
      | ${babylon.hraReport.summary.organ.statement1}       |
      | ${babylon.hraReport.summary.organ.statement2}       |
      | ${babylon.hraReport.summary.organ.statement3}       |
      | ${babylon.hraReport.summary.organ.statement4}       |

  Scenario: Verify the HRA Activity Report
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.activity.title}      |
      | ${babylon.hraReport.activity.subTitle}   |
      | ${babylon.hraReport.activity.statement1} |
      | ${babylon.hraReport.activity.statement2} |

  Scenario: Verify the HRA Nutrition Report
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.nutrition.title}      |
      | ${babylon.hraReport.nutrition.subTitle}   |
      | ${babylon.hraReport.nutrition.statement1} |
      | ${babylon.hraReport.nutrition.statement2} |
      | ${babylon.hraReport.nutrition.statement3} |
      | ${babylon.hraReport.nutrition.statement4} |
      | ${babylon.hraReport.nutrition.statement5} |
      | ${babylon.hraReport.nutrition.statement6} |
      | ${babylon.hraReport.nutrition.statement7} |
      | ${babylon.hraReport.nutrition.statement8} |
      | ${babylon.hraReport.nutrition.statement9} |


  Scenario: Verify the HRA Report - Keep It Up sub-section
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.keepItUp}                |
      | ${babylon.hraReport.lowFat}                  |
      | ${babylon.hraReport.lowFat.description}      |
      | ${babylon.hraReport.lowAlcohol}              |
      | ${babylon.hraReport.lowAlcohol.description}  |
      | ${babylon.hraReport.lowCaffeine}             |
      | ${babylon.hraReport.lowCaffeine.description} |
      | ${babylon.hraReport.redMeat}                 |
      | ${babylon.hraReport.redMeat.description}         |


  Scenario: Verify the HRA Report - Make a Change sub-section
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.makeAChange} |
      | ${babylon.hraReport.change1}     |
      | ${babylon.hraReport.change2}     |
      | ${babylon.hraReport.change3}     |
      | ${babylon.hraReport.change4}     |
      | ${babylon.hraReport.change5}     |

  Scenario: User should be able to access Babylon HRA - Healthcheck - Body
    When I click on "Healthcheck" link on digital twin screen
    When I click on "Body" link on digital twin screen
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.bodyButtton}  |
      | ${babylon.hraReport.body.blood}   |
      | ${babylon.hraReport.body.bones}   |
      | ${babylon.hraReport.body.brain}   |
      | ${babylon.hraReport.body.liver}   |
      | ${babylon.hraReport.body.thyroid} |
    And I click on "Back" link on digital twin screen

  Scenario: User should be able to access Babylon HRA - Healthcheck - Nutrition
    When I click on "Nutrition" link on digital twin screen
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.nutrition}                |
      | ${babylon.hraReport.nutrition.description}    |
    When I click on "Retake Assessment" link on digital twin screen
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.nutrition.retake}|
    And I click on "Back" link on digital twin screen
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.aboutDesease}             |
      | ${babylon.hraReport.about.nutrition.description} |
    And I click on "Back" link on digital twin screen


  Scenario: User should be able to access Babylon HRA - Healthcheck - Activity
    When I click on "Activity" link on digital twin screen
    Then I verify the HRA Results are displayed
      |${babylon.hraReport.activity}|
      |${babylon.hraReport.activity.subTitle}|
    When I click on "Retake Assessment" link on digital twin screen
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.activity.retake}|
      | ${babylon.hraReport.activity.retake2}|
    And I click on "Back" link on digital twin screen
    Then I verify the HRA Results are displayed
      | ${babylon.hraReport.aboutDesease}              |
      | ${babylon.hraReport.about.activity.description}|
    And I click on "Back" link on digital twin screen


  Scenario: User should be able to access Babylon HRA - Healthcheck - Mood
    When I click on "Mood" link on digital twin screen
    Then I verify the HRA Results are displayed
      |${babylon.hraReport.mood}|
      |${babylon.start.assesment}|
      | ${babylon.hraReport.mood.duration}|
    And I start the assessment
    Then I verify the HRA Results are displayed
      |${babylon.hraReport.mood.assessment}|
      And I click on "Back" link on digital twin screen