@RubyChatbot @OnePulseRegression @wealth
Feature: Verify User should be able to using the RUBY CHAT BOT for wealth My Goal functionality

  Scenario: Verify User should be able to register on app using email account
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName | Wealth         |
      | LastName  | New Goal       |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I click skip button
    Then I wait for 15 sec
    Then user should be landed to "Home" screen
    #Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the wealth screen options
    Then I navigate to wealth screen
    And I verify following texts are displayed
      | Wealth Channel |

  Scenario: Verify the terms and condition and proceed
    Then I navigate to finances wealth screen
    And I agree the Terms and Conditions to proceed

  Scenario: Verify User should be able to complete the registration successfully
    And I enter details for wealth profile registration
      | DateOfBirth | 21/02/1991 |
      | NRIC        | 557N       |
      | PostalCode  | 460105     |
    Then I verify financial wealth registration completed successfully
    Then I wait for 10 sec

  Scenario: Verify User can navigate to Ruby chat bot screen
    And I click "${wealth.ruby.chat.bot}" button on the app
    Then I wait for 15 sec

  Scenario: Verify User can abe to see the Ruby chat bot welcome screen options
    Then I wait for 15 sec
    And I verify following Ruby ChatBot texts are displayed
      | I’m Ruby, your AI-powered financial assistant.                                           |
      | In order to make the most of your money, we will need to work at it together!            |
      | Before we start let's deal with some legal stuff.                                        |
      | Wealth, with investments, your capital is at risk. Take time to read the risk warning.   |
      | And remember past performance is not a guide to the future performance of any investment |
    And I click "${ruby.chat.please.continue}" button on the app
    Then I wait for 15 sec
    And I verify following Ruby ChatBot texts are displayed
      | Ok..thanks for your patience!                                                  |
      | Do you have a specific question or can I assist you with one of these topics?. |

  Scenario: Verify User can abe to select the Savings Option in chat bot screen
    Then I verify following buttons are displayed
      | Retirement |
      | Saving     |
    And I click "${ruby.chat.bot.savings}" button on the app

  Scenario: Verify User can abe to select the Savings Option in chat bot screen
    Then I wait for 10 sec
    And I verify following Ruby ChatBot texts are displayed
      | Did you know that people that are setting up a goal are more likely to achieve it? |
      | I can help you define a saving plan to achieve your goals                          |
    Then I verify following buttons are displayed
      | Yes, please!                               |
      | Maybe later                                |
      | Could you tell me more about how it works? |
    And I click "${ruby.chat.bot.yes}" button on the app
    And I verify following Ruby ChatBot texts are displayed
      | What are you saving for?                                  |
      | I can help you define a saving plan to achieve your goals |
    And I click "${ruby.chat.bot.select}" button on the app
    Then I wait for 10 sec

  Scenario: Verify User can abe to enter goal amount in chat bot screen
    And I verify following Ruby ChatBot texts are displayed
      | How much would you like to save for this goal? |
    Then I wait for 10 sec
    And I enter the "${ruby.chat.goal.amount}"

  Scenario: Verify User can abe to see the Easy, Achievable, Challenging messages in chat bot screen
    Then I wait for 20 sec
    And I verify following Ruby ChatBot texts are displayed
      | Great!                                                                |
      | Based on your income, I can suggest a few plans to achieve that goal: |
      | Easy: save $2/month for 569 months                                    |
      | Achievable: save $4/month for 412 months                              |
      | Challenging: save $6/month for 330 months                             |
    And I click on EASY payment type plan
    And I click "${ruby.chat.bot.select}" button on the app

  Scenario: Verify User can abe to create the my goal using chat bot screen successfully
    Then I wait for 20 sec
    And I verify following Ruby ChatBot texts are displayed
      | Well done!                                                 |
      | Your goal is created and you have achieved your first step |
      | Let’s see how we can achieve this goal!                    |
      | Do you already have any savings to allocate to this goal?  |
      | Challenging: save $6/month for 330 months                  |

  Scenario: Verify User can abe to see default option for savings to allocate to this goal
    Then I verify following buttons are displayed
      | Yes |
      | No  |
    And I click "${ruby.chat.allocate.yes}" button on the app

  Scenario: Verify User can abe to allocate the savings to the goal using chat bot
    Then I wait for 10 sec
    And I verify following Ruby ChatBot texts are displayed
      | How much have you managed to save for this goal? |
    And I enter the "${ruby.chat.allocated.amount}"

  Scenario: Verify User can allocate the savings to the goal for Banking
  #  And I verify following Ruby ChatBot texts are displayed
  #    |Do you confirm you've saved more than your targer?|
  #  And I click "${ruby.chat.allocate.yes}" button on the app
    And I verify following Ruby ChatBot texts are displayed
      | Where is this money saved? |
    And I click "${ruby.chat.cash.savings}" button on the app
    Then I wait for 10 sec
    And I verify following Ruby ChatBot texts are displayed
      | Great! You’re moving at pace with your initial target! |
      | I can see that you have 1 saving goals.                |
      | You are doing great!                                   |
      | All your goals are on track.                           |
      | What do you want to do next?                           |
    And user click on "< Wealth" button
    Then I wait for 8 sec
    And user click on "< Wealth" button
    Then I navigate to wealth screen
    Then I navigate to finances wealth screen
    Then I wait for 5 sec

  Scenario: Verify User should be able to see created goal details in my goal homepage
    And I scroll down
    And I verify following texts are displayed
      | Save for children education |
      | Achieved                    |
      | Target                      |
      | Months to go                |
      | Moving at pace              |
      | $1,500                      |
      | $4,000                      |
    And I click grow my wealth tab

  Scenario: Verify User should be able to see created goal details in savings goal screen
    And I verify following texts are displayed
      | Save for children education |
      | Achieved                    |
      | Target                      |
      | Months to go                |
      | Moving at pace              |
      | $1,500                      |
      | $4,000                      |


