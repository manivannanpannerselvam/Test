@NotificationCenter @OnePulseRegression @pulseRegression @OPUATRegressionSG @notificationiOS
Feature: Verify Notification Center functionality on one pulse App

  @OPUATRegressionMY @NotificationCenter_my
  Scenario: User should be able to register on app with correct credentials using "Continue with Email"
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
    Then I click skip button
    Then user should be landed to "Home" screen
    Then I wait for 4 sec

  @OPUATRegressionMY @NotificationCenter_my
  Scenario: Navigate to notification screen via home screen
    Given I navigate to notification screen from home page
    Then I wait for 2 sec

  @OPUATRegressionMY @NotificationCenter_my
  Scenario: Verify User should be able to see the Notification screen texts
    And I verify following texts are displayed
      | ${notification.msg} |
#    And User verify following dynamic texts are displayed in My Notification screen
#      | ${completeprofile.notification} |


  Scenario: Then I navigate back to home screen from Notification Center
    Then I click on back button on notification screen to navigate to home screen

  Scenario: Verify User should be able navigate to Notification Center via My account
    Then I wait for 2 sec
    Then I navigate to notification center page

  Scenario: Verify User should be able to see the Notification screen texts
    And I verify following texts are displayed
      | ${no.notification.text}            |
      | ${check.notification.section.text} |
#      | ${completeprofile.notification} |


  Scenario:Verify User should be able to login using already registered credentials
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
#    And I assign "pulse67309064615@mailsac.com" to variable "PULSE_EMAIL"
    Then I change the country as required on registration page
    Then I wait for 3 sec
    And I click the Sign in link
    And I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | Pas$1234       |
    And User clicks on signin button
    Then I wait for 2 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify User should be able navigate to Notification Center
    Then I navigate to notification center page
#    Then I wait for 5 sec
#    Then I handle the pulse mate popup
#    Then I navigate to notification center page
    Then I wait for 4 sec
#    And user view the first notification from notification center
    And I verify following texts are displayed
      | ${no.notification.text}            |
      | ${check.notification.section.text} |

  #Scenario: Verify User should be able to see the Notification screen texts
  #  And I verify following texts are displayed
  #    |Hi Pulsemate!                                                              |
  #    |Take control of your health. A health check is a great start, and it does not take too long.|
  #    |Complete your health check now to visualize your health with the digital twin.              |
  #    |Received on                                                                                 |


