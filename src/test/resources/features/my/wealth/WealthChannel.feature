@my_wealth_channel @OPUATRegressionMY
Feature: Verify wealth channel functionality on one pulse App

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 10 sec
    And I click the Sign in link

  Scenario: login to the app with correct credentials using "Continue with Email"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify User should be able to navigate to wealth page
    And I click the Wealth Channel tile for Malaysia
    Then I verify following texts are displayed
      | Wealth Channels                                |
      | Investing 123                                  |
      | Equip yourself with the basic investment tools |
      | First Steps                                    |
      | The importance of investor education           |
    And I scroll down
    Then I verify following texts are displayed
      | Remove The Weeds                                               |
      | Dispel investment myths to achieve desired investment outcomes |
      | Mutual Funds                                                   |
      | Make mutual funds your first investment stop                   |

  Scenario: Verify User should be able to view the story post
    Then I click on "Mutual Funds" wealth channel topic
    Then I verify following texts are displayed
      | Mutual Funds                                 |
      | Make mutual funds your first investment stop |
    And I verify following social cite options are displayed
      | Like    |
      | Share   |
      | Comment |

  Scenario: Verify User should be able to Like the post
    And I read the "Mutual Funds" post like count
    And I Like the post
    Then I verify "Mutual Funds" post like count is increased
    And I Like the post

  Scenario: Verify User should be able to Share the post
    And I share the post
    Then I Verify the share with friends popup

  Scenario: Verify User should be able to Comment the post
    And I read the "Mutual Funds" post comment count
    And I commented in the post "${wealth.topic.comment}"
    Then I verify "Mutual Funds" post comment count is increased

  Scenario: Verify User should be able to view the full page article post
    Then I click on "Mutual Funds" topic for details full view

  Scenario: Verify User should be able to see the Like, Share, Comment options on full page article post
    Then I wait for 3 sec
    And I verify following social cite options are displayed
      | Like    |
      | Share   |
      | Comment |

  Scenario: Verify User should be able to Like the post in full article view screen
    And I Like the post
    And I Like the post

  Scenario: Verify User should be able to Share the post in full article view screen
    And I share the post
    Then I navigate back to previous page

  Scenario: Verify User should be able to Comment the post in full article view screen
    And I comment in full view post article "${wealth.topic.comment}"

  Scenario: Verify User can navigate to wealth homepage
    Then I navigate to story post page
    Then I click on "Mutual Funds" back button
    Then I click on "Wealth Channels" back button



