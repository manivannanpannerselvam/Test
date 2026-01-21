@babylon_hra_chathistory @babylonRegressionMY
Feature: Verify the BabyLon All Health Assessment chat history workflow is working as expected

  Scenario: Verify user can log in to OnePulse app
    Given User has pulse app
    Then I wait for 5 sec
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 5 sec
    And I click the Sign in link
    And I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${ha.chat.hstry.usr}   |
      | Password | ${babylon.ha.password} |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    And user should be landed to "Home" screen

  Scenario: Delete previous health assessment history
    When I navigate to Babylon Symptoms Page
    And I click on view chat history
    And I delete the latest babylon chat history
    Then I verify  that confirmation alert message is displayed
    And I move back to home screen from view chat history screen

  Scenario: User should be able to access and continue assessment from chat history Pulse app
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I wait for 2 sec
    And I click on Babylon Health Assessment Get Started button
    Then I verify following options are present for assessment
      | ${babylon.ha.fullassessment.txt} |
      | ${babylon.ha.nutrition.txt}      |
      | ${babylon.ha.mood.txt}           |
      | ${babylon.ha.activity.txt}       |
    When I click on "${babylon.ha.nutrition.txt}" option for health assessment
    And I handle Babylon "ChatHistory" questions and answers
    Then I wait for 2 sec

  Scenario: Verify user can continue the assessment
    And I click on back button from health-assessments to move back to home
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I click on Babylon Health Assessment Get Started button
    When I click on "${babylon.ha.nutrition.txt}" option for health assessment
    Then I verify that health assessment resumption message is displayed