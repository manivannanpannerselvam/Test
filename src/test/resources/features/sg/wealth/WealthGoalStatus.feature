@WealthNewGoalStatus @OnePulseRegression @wealth
Feature: Verify User should be able to Create multiple goals with different STATUS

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
    Then I wait for 8 sec
    Then user should be landed to "Home" screen
    Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the wealth screen options
    Then I navigate to wealth screen
    And I verify following texts are displayed
      |Wealth Channel                        |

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

  Scenario: Verify User can create the new goal by entering required details
    And I enter details for create the new goal
      | GoalName            | Buy a car          |
      | GoalAmount          | 50000              |
    And user click on "Launch the Simulation" button

  Scenario: Verify User should be able to see EASY goal assessment screen details
    And user click on "Easy" button
    And I verify following texts are displayed
      |Buy a car                                 |
      |Easy                                      |
      |Achievable                                |
      |Challenging                               |
  Scenario: Verify User can able to create a new goal successfully
    And user click on "Setup the Goal" button

  Scenario: Verify User should be able to see OFF TRACK Status in created goal
    And I verify following texts are displayed
      |Target amount           |
      |My Savings              |
    And I scroll down
    And I verify following texts are displayed
      |Back to My Goals        |
    And user click on "Back to My Goals" button

  Scenario: Verify User should be able to see created goal details in savings goal screen
    And I verify following texts are displayed
      |Buy a car                                |
      |Achieved                                 |
      |Target                                   |
      |Months to go                             |
      |Off track                                |
    And user click on "Buy a car" button
  Scenario: Verify User should be able to see delete pop up for the created goal
    And I delete the created goal
    And I verify following texts are displayed
      |Yes           |
    And user click on "Yes" button

  Scenario: Verify User can add a new goal from savings goal screen
    And user click on "Add a New Goal" button
    And I enter details for create the new goal
      | GoalName            | Buy a Home         |
      | GoalAmount          | 5000               |
    And user click on "Launch the Simulation" button
    And user click on "Easy" button
    And user click on "Setup the Goal" button
    Then I wait for 8 sec
    And I scroll down

  Scenario: Verify User should be able to see Add to my savings screen details
    And I scroll down
    And user click on "Add My Savings" button
    And I verify following texts are displayed
      |Bank accounts                                       |
      |Cash savings                                        |
      |E-Wallet                                            |
    And I enter the balance for this goal amount "${execeeding.status.goal.amount}"
    And user click on "Allocate Saving" button
    Then I wait for 10 sec

  Scenario: Verify User should be able to see Allocate Savings screen details
    And I verify following texts are displayed
      |See my new plan based on the updated information. |
    And I scroll down
    And user click on "Confirm the Plan" button
    Then I wait for 8 sec
    And I scroll down
    And user click on "Back to My Goals" button

  Scenario: Verify User should be able to see EXCEEDING Status in savings goal screen
    And I verify following texts are displayed
      |Buy a Home                               |
      |Achieved                                 |
      |Target                                   |
      |Months to go                             |
      |Exceeding                                |
    And user click on "Buy a Home" button

  Scenario: Verify User should be able to see delete pop up for the created goal
    And I delete the created goal
    And I verify following texts are displayed
      |Yes           |
    And user click on "Yes" button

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
    Then I wait for 59 sec
    Given I create connection for api service
    And I set endpoint url for reading email as "https://mailsac.com/api/addresses/${PULSE_EMAIL}/messages/"
    And I send request to "get" the otp with "https://mailsac.com/api/raw/${PULSE_EMAIL}/" stored into variable "EMAIL_OTP"
    And I enter "${EMAIL_OTP}" OTP
    Then I click skip button
    Then I wait for 8 sec
    Then user should be landed to "Home" screen
    Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the wealth screen options
    Then I navigate to wealth screen
    And I verify following texts are displayed
      |Wealth Channel                        |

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

  Scenario: Verify User can add a new goal from savings goal screen
    And I enter details for create the new goal
      | GoalName            | Buy a Bike         |
      | GoalAmount          | 10000              |
    And user click on "Launch the Simulation" button
    And user click on "Easy" button
    And user click on "Setup the Goal" button

  Scenario: Verify User should be able to see Another created goal details
    And I verify following texts are displayed
      |Off track               |
      |My Savings              |
    And I scroll down
    And I verify following texts are displayed
      |Back to My Goals        |
    And I scroll down

  Scenario: Verify User can add the second goal with savings plan
    And user click on "Add My Savings" button
    And I enter the balance for this goal amount "${completed.status.goal.amount}"
    And user click on "Allocate Saving" button
    Then I wait for 5 sec

  Scenario: Verify User should be able to see Second goal Allocate Savings screen details
    And I verify following texts are displayed
      |See my new plan based on the updated information. |
    And I scroll down
    And user click on "Confirm the Plan" button

  Scenario: Verify User should be able to see Add another goal plan status
    And I verify following texts are displayed
      |Completed               |
    And I scroll down
    And I verify following texts are displayed
      |Back to My Goals        |
    And user click on "Back to My Goals" button

  Scenario: Verify User should be able to see COMPLETED status in savings goal screen
    And I verify following texts are displayed
      |Buy a Bike                               |
      |Achieved                                 |
      |Target                                   |
      |Months to go                             |
      |Completed                                |
    And user click on "Buy a Bike" button

  Scenario: Verify User should be able to see delete pop up for the created goal
    And I delete the created goal
    And I verify following texts are displayed
      |Yes           |
    And user click on "Yes" button

  Scenario: Verify User can add a new goal from savings goal screen
    And user click on "Add a New Goal" button
    And I enter details for create the new goal
      | GoalName            | Buy a Land         |
      | GoalAmount          | 5000               |
    And user click on "Launch the Simulation" button
    And user click on "Easy" button
    And user click on "Custom My Goal" button
    And user click on "I have a target date" button
    And I enter my custom goal date "${my.custom.goal.date}"
    And user click on "Launch the Simulation" button
    And user click on "Setup the Goal" button

  Scenario: Verify User should be able to see Another created goal details
    And I verify following texts are displayed
      |Off track               |
    And I scroll down
    And I verify following texts are displayed
      |Back to My Goals        |
    And I scroll down

  Scenario: Verify User can add the second goal with savings plan
    And user click on "Add My Savings" button
    And I enter the balance for this goal amount "${moving.status.goal.amount}"
    And user click on "Allocate Saving" button
    Then I wait for 10 sec

  Scenario: Verify User should be able to see Second goal Allocate Savings screen details
    And I verify following texts are displayed
      |See my new plan based on the updated information. |
    And I scroll down
    And user click on "Confirm the Plan" button

  Scenario: Verify User should be able to see Add another goal plan status
    And I verify following texts are displayed
      |Moving at pace          |
    And I scroll down
    And I verify following texts are displayed
      |Back to My Goals        |
    And user click on "Back to My Goals" button

  Scenario: Verify User should be able to see MOVING AT PACE status in savings goal screen
    And I verify following texts are displayed
      |Buy a Land                               |
      |Achieved                                 |
      |Target                                   |
      |Months to go                             |
      |Moving at pace                           |

