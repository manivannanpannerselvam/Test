@MySettings @OnepulseRegression @Sanity @Sanity1 @OPUATRegressionSG
Feature: Verify MySettings functionality in Account screen

#  Scenario: Verify User should be able to navigate to Edit profile screen and should be able to change the profile on app
#    Given User has pulse app
#    And I assign "${onepulse.login.edit.profile}" to variable "PULSE_EMAIL"
#    When I navigate to login page
#    When user enters credentials
#      | UserName | ${PULSE_EMAIL} |
#      | Password | Pas$1234      |
#    And User clicks on signin button
#    Then I wait for 40 sec
#    Given I create connection for api service
#    And I set endpoint url for reading email as "https://mailsac.com/api/addresses/${PULSE_EMAIL}/messages/"
#    And I send request to "get" the otp with "https://mailsac.com/api/raw/${PULSE_EMAIL}/" stored into variable "EMAIL_OTP"
#    And I enter "${EMAIL_OTP}" OTP
#    Then user should be landed to "Home" screen
#    Then user navigate to account page

  Scenario: User should be able to login on app with correct credentials using "Continue with Gmail"
    Given User has pulse app
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | ${Password.text}       |
    And User clicks on signin button
  #  Then I wait for 59 sec
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed home screen

  Scenario: Verify the My Feedback screen in Account tab
    Then I wait for 5 sec
    And I click the Account icon in Home screen
    And I click the My Feedback icon in Account screen
    And I click the Feedback start icon in Account screen
    Then I verify following texts are Displayed
      | ${HealthArticles.text}   |
      | ${BMI.text}               |
      | ${Wrinkle.text}           |
      | ${Health.Assessment.text} |

  Scenario: Verify the submit functionality in My feedback screen
    And I click the Health Articles icon in Account screen
    And I enter the "Feedback" in welcome to Feedback Screen
      | mobileNumber | 98678419 |
    And I click the Submit icon in Feedback Screen

  Scenario: Verify the Pulse Personalised tab
    Then I wait for 3 sec
    And I click the Pulse by Personalised icons
    Then I wait for 3 sec
    And I click the save button in pulse personalised icons
    And I click the Ok button in pulse personlised screen
    And I click the Back icon in pulse personalised screen

  Scenario: Verify the Marketing Consent in Account tab
    And I click the Marketing content
    Then I wait for 3 sec
    Then I verify the following text "Marketing Consent" Screens
      | ${Marketing.Consent.text} |
    And I click the save button in pulse personalised icons
    And I click the Ok button in pulse personlised screen
    And I click the Back icon in pulse Marketing Consent