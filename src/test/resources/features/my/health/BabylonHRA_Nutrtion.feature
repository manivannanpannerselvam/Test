@babylon_health_assessment_report @OnepulseRegression @ignore
Feature: Verify the BabyLon All Health Assessment workflow for report are working as expected


#  Use the new registration or delete the previous assessments for the logged in user
#  Scenario: Launch the app and select the country as per specified lbu
#    Given User has pulse app
#    And I assign "${hra.assessment.email.id}" to variable "PULSE_EMAIL"
#    And user click on "CONTINUE WITH EMAIL" with Email button
#    Then I change the country as required on registration page
#    Then I wait for 5 sec
#    And I click the Sign in link
#    Given I select the language option on toggle bar as required on login page
#    When user enters credentials
#      | UserName | ${PULSE_EMAIL}  |
#      | Password | ${hra.password} |
#    And User clicks on signin button
#    And I wait for 5 sec
#    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
#    Then user should be landed to "Home" screen

#  Scenario: Delete previous health assessment history
#    When I navigate to Babylon Symptoms Page
#    And I click on view chat history
#    And I delete the latest babylon chat history
#    Then I verify  that confirmation alert message is displayed
#    And I move back to home screen from view chat history screen


  Scenario: User should be able to Register for Babylon HRA
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    Then I wait for 2 sec
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 2 sec
    Then I navigate to pulse registration page and select the lang on toggle bar then click on continue with email button
    Then I wait for 2 sec
    When user enters registration details
      | FirstName | testAutomation |
      | LastName  | testAutomation |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 2 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | ${registration.mobile.number} |
    And I click the continue button
    And I choose my wellness goals under wellness plan screen
    And I click the continue button
    And I click the date in Date of Birth field
    And I click the Done icon
    And I click the continue button
    And I select the  Male icon
    And I click the continue button
    And I click on Calculate BMI button
    And I click the continue button
    And I select the "How active are you?" in doing exercise
    And I click the continue button
    And I select my favorite food dietary
    And I click the continue button
    And I answer as "Yes" to "Any Food allergies?"
    And I click the continue button
    And I verify that "Tracking your activity is trending" is displayed
    And I click on connect Later button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    Then I click skip buttons
    Then user should be landed to "Home" screen

  Scenario: Verify the user can start the HRA
    When I clicks on Health button
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I confirm the registration
    And I click on Babylon Health Assessment Get Started button
    Then I verify following options are present for assessment
      | ${babylon.ha.fullassessment.txt} |
      | ${babylon.ha.nutrition.txt}      |
      | ${babylon.ha.mood.txt}           |
      | ${babylon.ha.activity.txt}       |

    When I click on "${babylon.ha.nutrition.txt}" option for health assessment
    Then I handle Babylon "HRA_NutritonAll" HRA questions and answers
#    Then user should be prompted to submit Assessment Feadback
#      |${hra.assessmentFeadbackcal.Title}|
#      |${hra.assessmentFeadback.description}|
#      |${hra.assessmentFeadback.thankYouNote}|
#      |${hra.assessmentFeadback.continueButton}|
#      |${hra.assessmentFeadback.notNowButton}|
#    And user clicks on Not Now button on HRA Feedback screen

    Scenario: User should be able to view the Digital Twin when the HRA is completed
    Then I verify following options are present for assessment
        |${babylon.hra.completeAssessmet1}|
        |${babylon.hra.completeAssessmet2}|

    When I clicks on View Digital Twin button
    When I click on "Report" link on digital twin screen
    When I click on "Body" link on digital twin screen

    And I close the health Assessment screen
    Then I sign out from pulse app