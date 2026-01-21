@HealthChannel @OnePulseRegression @pulseRegression @Sanity @OPUATRegressionSG @OPUATRegressionMY
Feature: Verify My Health Content functionality on one pulse App

#  Scenario: Verify User should be able to login using email account
#    Given User has pulse app
#    And user click on "CONTINUE WITH GOOGLE" with Google button
#    And I click the "Email"  in Continue with Gmail
#      | Emailid  | ${facebook.text} |
#      | Password  | pulsesgqa@123 |
#    Then user should be landed home screen

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And Logout of pulse app if user is logged in
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 3 sec
    And I click the Sign in link

  Scenario: User should be able to login on app with correct credentials using "Continue with Email"
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${login.password} |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify User should be able to navigate to Health page
    Then I navigate to Health Content screen
    Then I wait for 8 sec
    And I verify following texts are displayed
      | Health Channels |
    And I verify the following texts "My Health Content" in Screen
      | Category |
      | Like     |
      | Share    |
      | Comment  |

#  Scenario: Verify User should be able to Like the post
#    And I read the "Brisk Walking" post like count
#    And I Like the post
#    Then I verify "Brisk Walking" post like count is increased
#    And I Like the post

#  Scenario: Verify User should be able to Share the post
#    And I share the post
#    Then I Verify the share with friends popup

#  Scenario: Verify User should be able to Comment the post
#    And I read the "Health Channels" post comment count
#    And I commented in the post "${wealth.topic.comment}"
#    Then I verify "Health Channels" post comment count is increased


#  Scenario: Verify User should be able to view the story post
#    Then I click on "Brisk Walking" wealth channel topic

  Scenario: Verify User should be able to view the full page article post
    Then I click on "Health Channels" topic for details full view
    Then I wait for 10 sec

  Scenario: Verify User should be able to see the Like, Share, Comment options on full page article post
    And I verify the following texts "My Health Content" in Screen
      | Like    |
      | Share   |
      | Comment |

  Scenario: Verify User should be able to Like the post in full article view screen
    And I Like the post
    And I Like the post

  Scenario: Verify User should be able to Share the post in full article view screen
    And I share the post
    Then I navigate back to previous page

  Scenario: Verify User can navigate to Health homepage
    Then I navigate to story post page

