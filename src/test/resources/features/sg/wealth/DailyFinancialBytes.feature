@WDailyFinancialBytes @OnePulseRegression @wealth
Feature: Verify User should be able to using the wealth daily financial functionality

  Scenario: Verify User should be able to register on app using email account
    Given User has pulse app
    And I assign "${wealth.login.id}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | Pas$1234       |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 15 sec
    Then user should be landed to "Home" screen
    #Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the wealth screen options
    Then I navigate to wealth screen
    And I verify following texts are displayed
      |Wealth Channel                        |
      |Learn Investing Basics                |
      |Wealth                                |
      |Care about your finances              |

  Scenario: Verify the terms and condition and proceed
    Then I navigate to finances wealth screen
    Then I wait for 15 sec
    And I scroll down
    And I click "${wealth.daily.bytes}" button on the app
   # And I click "${wealth.check.box.open}" button on the app

  Scenario: Verify User should be able to see checkbox options
    And I verify following texts are displayed
     # |Financial Health                      |
     # |Protection                            |
      |retirement                            |
     # |Saving and Investing                  |
     # |Family                                |
      |Custom your goal                      |

  Scenario: Verify User can create the new goal by entering required details
    And user click on "retirement" button
    And I click "${wealth.check.box.close}" button on the app

