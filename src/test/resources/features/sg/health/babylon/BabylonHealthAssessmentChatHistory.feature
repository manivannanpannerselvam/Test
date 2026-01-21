@ignore
Feature: Verify the BabyLon All Health Assessment chat history workflow is working as expected

  Scenario: New user registration in OnePulse app


    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    Then I wait for 2 sec
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 2 sec
    Then I navigate to pulse registration page and select the lang on toggle bar then click on continue with email button
    Then I wait for 2 sec
    When user enters registration details
      | FirstName   | testAutomation |
      | LastName    | testAutomation |
      | Email       | ${PULSE_EMAIL} |
      | Password    | Pas$1234       |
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
    And I enter my height and weight details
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
#    And I click the continue button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    Then I click skip buttons
    And user should be landed to "Home" screen

  Scenario: User should be able to access and continue assessment from chat history Pulse app
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I wait for 2 sec
    And I enter babylon registration details
      | FirstName | Pulse      |
      | LastName  | QA         |
      | Gender    | Male       |
      | DOB       | 13-11-1984 |
    And I confirm the registration
    And I click on Babylon Health Assessment Get Started button
    Then I verify following options are present for assessment
      | Full Assessment |
      | Nutrition       |
      | Activity        |
      | Mood            |
    When I click on "Nutrition" option for health assessment
    And I handle Babylon "ChatHistory" questions and answers
     # | Hi, welcome to Healthcheck! It's nice to meet you.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | Nice to meet you too || Sure, let's go!      |
    Then I wait for 2 sec
    And I click on back button from health-assessments to move back to home
    When user clicks on 'CheckSymptoms' link
    And I click on view chat history
    And I delete the latest babylon chat history
    Then I verify  that confirmation alert message is displayed
    And I move back to home screen from view chat history screen
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I click on Babylon Health Assessment Get Started button
    When I click on "Nutrition" option for health assessment
    Then I verify that "Last conversation was not completed. Please complete that to move further." message is not displayed
