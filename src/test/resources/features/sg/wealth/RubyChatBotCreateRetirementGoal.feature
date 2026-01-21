@RubyChatbotRetirementGoal @OnePulseRegression @wealth @sanityTest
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
    Then I wait for 5 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | 98678419 |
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
    And I answer as "Yes" to "Food Allergies are common?"
    And I click the continue button
    And I verify that "Tracking your activity is trending" is displayed
    And I click the continue button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    And I enter NRIC number last 4 digits "122F"
  #  And I click the continue button
    Then I click skip buttons
    Then I wait for 15 sec
    Then user should be landed to "Home" screen
   # Then I handle the pulse mate popup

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

  Scenario: Verify User can abe to select the Retirement Option in chat bot screen
    Then I verify following buttons are displayed
      | Retirement |
      | Saving     |
    And I click "${ruby.chat.bot.retirement}" button on the app

  Scenario: Verify User can abe to select the Savings Option in chat bot screen
    Then I wait for 10 sec
    And I verify following Ruby ChatBot texts are displayed
      | When planning for retirement you need to work out when to retire and how much money you will need. |
      | At what age would you like to retire?                          |
    And I enter the "${ruby.chat.retirement.age}"
    #Then I verify following buttons are displayed
    #  | Be mindful that the re-employment age is 67 years old. This will be raised to 68 from July 1st 2022  |
    #  | Based on what I know about you, the following retirement income will get you a Simple lifestyle in Singapore|
    Then I verify following buttons are displayed
      | Simple: $3,073/month                    |
      | I would like to see more lifestyles     |
    And I click "${ruby.chat.simple.option}" button on the app

    And I verify following Ruby ChatBot texts are displayed
      | Awesome! Your goal is all set                             |
      | In order to measure your progress towards your goal, can you tell us the Total Balance for all your retirement savings plans? |
    And I enter the "${ruby.chat.retirement.savings.plan}"
    And I verify following Ruby ChatBot texts are displayed
    |How much do you contribute to this account each month?|
    And I enter the "${ruby.chat.retirement.monthly.contribution}"
    And I verify following Ruby ChatBot texts are displayed
    |nd your employer ? (if not applicable put 0)|
    And I enter the "${ruby.chat.retirement.employer}"
    And I verify following Ruby ChatBot texts are displayed
      |What kind of investor are you?|
    Then I verify following buttons are displayed
      |Conservative |
      |Moderate     |
      |Aggressive   |
    And I click "${ruby.chat.bot.moderate}" button on the app
    Then I wait for 10 sec

  Scenario: Verify User can abe to enter goal amount in chat bot screen
    And I verify following Ruby ChatBot texts are displayed
      | I’ve estimated that you’re likely to get a monthly retirement income of $8,389 when you retire at age 70 |
      |This is including your CPF LIFE monthly income of $584 that you should get from age 65 for the rest of your life|
      |That’s good, you’re moving at pace with your target retirement income                                       |
      |Can I help you with something else ?                                                                        |
    Then I wait for 10 sec


  Scenario: Verify User can abe to see the Easy, Achievable, Challenging messages in chat bot screen
    Then I wait for 20 sec
    Then I verify following buttons are displayed
      | Add a retirement plan         |
      | Talk to an advisor            |
      |Update my retirement goal      |
      |Thanks, but I am not interested|

  Scenario: Verify User can abe to see the Easy, Achievable, Challenging messages in chat bot screen
    And user click on "< Wealth" button
    Then I wait for 8 sec
    And user click on "< Wealth" button
    Then I navigate to wealth screen
    Then I navigate to finances wealth screen
    Then I wait for 5 sec

  Scenario: Verify User should be able to see created goal details in my goal homepage
    And I scroll down
    And I verify following texts are displayed
      | Save for retirement         |
      | Achieved                    |
      | Target                      |
      | Exceeding                   |
    And I click grow my wealth tab

  Scenario: Verify User should be able to see created goal details in savings goal screen
    And I verify following texts are displayed
      | Save for retirement         |
      | Achieved                    |
      | Target                      |
      | Exceeding                   |


