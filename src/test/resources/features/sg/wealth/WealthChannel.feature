@WealthChannel @OnePulseRegression @pulseRegression @wealth @OPUATRegressionSG
Feature: Verify wealth channel functionality on one pulse App

  Scenario: Verify User should be able to login using email account
    Given User has pulse app
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    When I navigate to login page
    Given I create connection for api service
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | Pulse@123      |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify User should be able to navigate to wealth page
    Then I navigate to wealth screen
    And I verify following wealth homepage options
      |Wealth Channel                        |
      |Learn Investing Basics                |
      |Wealth                                |
      |Care about your finances              |

  Scenario: Verify User should be able to see the wealth screen options
    Then I navigate to wealth channel explore page
    And I verify following social cite options are displayed
      |Wealth Channels                       |
      |Learn Investing Basics                |
      #|Importance of Money Parenting         |
      |What should I as a Parent know?       |

  Scenario: Verify User should be able to view the story post
    Then I click on "Learn Investing Basics" wealth channel topic

  Scenario: Verify User should be able to see the story post Like, Share, Comment options
    And I verify following social cite options are displayed
      |Like                        |
      |Share                       |
      |Comment                     |

  Scenario: Verify User should be able to Like the post
    And I read the "Learn Investing Basics" post like count
    And I Like the post
    Then I verify "Learn Investing Basics" post like count is increased
    And I Like the post

  Scenario: Verify User should be able to Share the post
    And I share the post
    Then I Verify the share with friends popup

  Scenario: Verify User should be able to Comment the post
    And I read the "Learn Investing Basics" post comment count
    And I commented in the post "${wealth.topic.comment}"
    Then I verify "Learn Investing Basics" post comment count is increased

  Scenario: Verify User should be able to view the full page article post
    Then I click on "Learn Investing Basics" topic for details full view

  Scenario: Verify User should be able to see the Like, Share, Comment options on full page article post
    Then I wait for 5 sec
    And I verify following social cite options are displayed
      |Like                        |
      |Share                       |
      |Comment                     |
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
    Then I click on "Learn Investing Basics" back button
    Then I click on "Wealth Channels" back button



