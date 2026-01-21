@WealthNewGoal @OnePulseRegression @wealth
Feature: Verify User should be able to using the wealth My Goal End to End functionality

  Scenario: Verify User should be able to register on app using email account
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName   | Wealth         |
      | LastName    | New Goal       |
      | Email       | ${PULSE_EMAIL} |
      | Password    | Pas$1234       |
    And taps on continue "Sign_Up" button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I click skip button
    Then I wait for 15 sec
    Then user should be landed to "Home" screen
    #Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the wealth screen options
    Then I wait for 5 sec
    Then I navigate to wealth screen
    And I verify following texts are displayed
      |Wealth Channel                        |
    #  |Learn Investing Basics                |
      |Wealth                                |
    #  |Care about your finances              |

  Scenario: Verify the terms and condition and proceed
    Then I navigate to finances wealth screen
    And I agree the Terms and Conditions to proceed

  Scenario: Verify User should be able to complete the registration successfully
    And I enter details for wealth profile registration
      | DateOfBirth   | 21/02/1991         |
      | NRIC          | 557N               |
      | PostalCode    | 460105             |
    Then I verify financial wealth registration completed successfully

  Scenario: Verify User can navigate to new goal page
    And I click grow my wealth tab
    And user click on "Custom your goal" button

  #Scenario: Verify User should be able to see the New Goal screen options
  #  And I verify following texts are displayed
  #    |First Step to Get Started                                    |
  #    |We need your information to give you accurate solutions      |
  #    |Annual income*                                               |
  #    |Date of birth                                                |
  #    |OK                                                           |

  #Scenario: Verify User should be able to see the alert message with out enter the annul income
  #  And user click on "OK" button
  #  And I verify following texts are displayed
  #    |please input valid amount      |

  Scenario: Verify User should be able to see the New Goal screen options
    And I verify following texts are displayed
      |Your goal name                      |
      |Target amount                       |
      |Launch the Simulation               |
      |Cancel                              |

  Scenario: Verify User should be able to see the alert message with out enter the goal and amount
    And user click on "Launch the Simulation" button
    And I verify following texts are displayed
      |please input valid goal name              |
      |please input valid target amount          |

  Scenario: Verify User can create the new goal by entering required details
    And I enter details for create the new goal
      | GoalName            | Buy a car          |
      | GoalAmount          | 50000              |
    And user click on "Launch the Simulation" button

  Scenario: Verify User should be able to see EASY goal assessment screen details
    And user click on "Easy" button
    Then I wait for 5 sec
    And I verify following texts are displayed
      |Buy a car                                 |
      |Based on your current income, you should be able to reach your goal of $50,000 in about 1227 months.                  |
      |Easy                                      |
      |Achievable                                |
      |Challenging                               |
      |monthly contribution                      |
      |Duration                                  |
      |Start date                                |
      |End date                                  |
      |$2.08/month                               |
      |1227 months                               |
      |Custom My Goal                            |
      |Setup the Goal                            |

  Scenario: Verify User should be able to see ACHIEVABLE goal assessment screen details
    And user click on "Achievable" button
    Then I wait for 5 sec
    And I verify following texts are displayed
      |Buy a car                                 |
      |Based on your current income, you should be able to reach your goal of $50,000 in about 1040 months.                  |
      |Easy                                      |
      |Achievable                                |
      |Challenging                               |
      |monthly contribution                      |
      |Duration                                  |
      |Start date                                |
      |End date                                  |
      |$4.17/month                               |
      |1040 months                               |
      |Custom My Goal                            |
      |Setup the Goal                            |

  Scenario: Verify User should be able to see CHALLENGING goal assessment screen details
    And user click on "Challenging" button
    Then I wait for 5 sec
    And I verify following texts are displayed
      |Buy a car                                 |
      |Based on your current income, you should be able to reach your goal of $50,000 in about 932 months.                  |
      |Easy                                      |
      |Achievable                                |
      |Challenging                               |
      |monthly contribution                      |
      |Duration                                  |
      |Start date                                |
      |End date                                  |
      |$6.25/month                               |
      |932 months                                |
      |Custom My Goal                            |
      |Setup the Goal                            |
    And user click on "Easy" button

  Scenario: Verify User should be able to SET CUSTOM GOAL assessment screen details
    And user click on "Custom My Goal" button
    And I verify following texts are displayed
      |My goal name               |
      |Target amount              |
      |Initial one-off payment    |
      |Ideal monthly contribution |
    And user click on "< Custom My Goal" button

  Scenario: Verify User can able to create a new goal successfully
    And user click on "Setup the Goal" button

  Scenario: Verify User should be able to edit the created goal
    And I edit the created goal
    And user click on "Launch the Simulation" button
    And user click on "Setup the Goal" button

  Scenario: Verify User should be able to see delete pop up for the created goal
    And I delete the created goal
    And I verify following texts are displayed
      |Yes           |
      |Cancel        |
    And user click on "Cancel" button

  Scenario: Verify User should be able to see created goal details
    And I verify following texts are displayed
      |Target amount           |
      |Months to go            |
      |$50,000.00              |
      |1227 months             |
      |Status                  |
      |Off track               |
      |Ideal contribution      |
      |Start date              |
      |End date                |
      |My Savings              |
    And I scroll down
    And I verify following texts are displayed
      |No active account       |
      |Add My Savings          |
      |Back to My Goals        |

  Scenario: Verify User should be able to see Add to my savings screen details
    And user click on "Add My Savings" button
    And I verify following texts are displayed
      |Update my plan with money I have already saved in.  |
      |Account type                                        |
      |Bank accounts                                       |
      |Cash savings                                        |
      |E-Wallet                                            |
      |Account name                                       |
      |My balance for this goal                           |
    And I enter the balance for this goal amount "${achieve.my.goal.amount}"

    And user click on "Allocate Saving" button

  Scenario: Verify User should be able to see Allocate Savings screen details
    And I verify following texts are displayed
      |See my new plan based on the updated information. |
      |Target amount                                     |
      |$50,000.00                                        |
      |Before                                            |
      |After                                             |
      |Confirm the Plan                                  |
    And I scroll down
    And user click on "Confirm the Plan" button

  Scenario: Verify User can verify the savings plan details
    And I verify following texts are displayed
      |See my new plan based on the updated information. |

  Scenario: Verify User can navigate to my goal homepage
    And user click on "Back to Previous" button
    And user click on "< Achieve My Goal" button
    And user click on "< Achieve My Goal" button
    And user click on "< Goal Detail" button
    And user click on "< Saving Goals" button
    Then I wait for 5 sec
    And I scroll down

  Scenario: Verify User should be able to see created goal details in my goal homepage
    And I verify following texts are displayed
      |Buy a car                                |
      |Achieved                                 |
      |Target                                   |
      |Months to go                             |
      |Off track                                |
    And I click grow my wealth tab

  Scenario: Verify User should be able to see created goal details in savings goal screen
    And I verify following texts are displayed
      |Buy a car                                |
      |Achieved                                 |
      |Target                                   |
      |Months to go                             |
      |Off track                                |
      |Add a New Goal                           |

  Scenario: Verify User can add a new goal from savings goal screen
    And user click on "Add a New Goal" button
    And I enter details for create the new goal
      | GoalName            | Buy a Home         |
      | GoalAmount          | 10000              |
    And user click on "Launch the Simulation" button
    And user click on "Easy" button
    And user click on "Setup the Goal" button

  Scenario: Verify User should be able to see Another created goal details
    And I verify following texts are displayed
      |Target amount           |
      |Months to go            |
      |$10,000.00              |
      |799 months              |
      |Status                  |
      |Off track               |
      |Ideal contribution      |
      |Start date              |
      |End date                |
      |My Savings              |
    And I scroll down
    And I verify following texts are displayed
      |No active account       |
      |Add My Savings          |
      |Back to My Goals        |
    And I scroll down

  Scenario: Verify User can add the second goal with savings plan
    And user click on "Add My Savings" button
    And I enter the balance for this goal amount "${easy.my.goal.amount}"
    Then I wait for 10 sec
    And user click on "Allocate Saving" button

  Scenario: Verify User should be able to see Second goal Allocate Savings screen details
    And I verify following texts are displayed
      |See my new plan based on the updated information. |
      |Target amount                                     |
      |$10,000.00                                        |
      |Before                                            |
      |After                                             |
      |Confirm the Plan                                  |
    And I scroll down
    And user click on "Confirm the Plan" button

  Scenario: Verify User should be able to see Add another goal plan status
    And I verify following texts are displayed
      |Target amount           |
      |Months to go            |
      |$10,000.00              |
      |1162 months             |
      |Status                  |
      |Exceeding               |
      |Ideal contribution      |
      |Start date              |
      |End date                |
      |My Savings              |
    And I scroll down
    And I verify following texts are displayed
      |Bank accounts           |
      |My account              |
      |Back to My Goals        |
    And user click on "Back to My Goals" button

  Scenario: Verify User should be able to see Added another goal status in savings goal screen
    And I verify following texts are displayed
      |Buy a Home                               |
      |Achieved                                 |
      |Target                                   |
      |Months to go                             |
      |Exceeding                                |
      |Add a New Goal                           |


