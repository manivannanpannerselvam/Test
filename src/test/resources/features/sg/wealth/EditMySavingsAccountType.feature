@WealthEditGoalAccountType @OnePulseRegression @wealth @sanityTest
Feature: Verify User should be able to Edit Savings account for created Goal

  Scenario Outline: Verify the Multiple User Register login using "Continue with Email"

    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    Then I wait for 2 sec
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName | testAutomation |
      | LastName  | testAutomation |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 9 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | ${registration.mobile.number} |
    And I click the continue button
    And I choose my wellness goals under wellness plan screen
    And I click the continue button
    And I click the date in Date of Birth field
#    And I Select the "mobile number" in welcome to pulse
#      | mobileNumber | 13 |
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
   # And I click the continue button
    Then I click skip buttons
    Then user should be landed home screen
    #Then user should be landed to "Home" screen
    And I click the Account icon in Home screen
    And I click the sign out from pulse app
    Then I wait for 4 sec
    When user enters password credentials in sigin screen
      | Password | Pas$1234 |
    And User clicks on signin button
    Then I wait for 8 sec
    Then user should be landed home screen

    Examples:
      | EMAIL                               |
      | taf-${RANDOM_NUMBER}@mailinator.com |
    #Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the wealth screen options
    Then I navigate to wealth screen
    And I verify following texts are displayed
      | Wealth Channel           |
      | Learn Investing Basics   |
      | Wealth                   |
      | Care about your finances |

  Scenario: Verify the terms and condition and proceed
    Then I navigate to finances wealth screen
    And I agree the Terms and Conditions to proceed

  Scenario: Verify User should be able to complete the registration successfully
    And I enter details for wealth profile registration
      | DateOfBirth | 21/02/1991 |
      | NRIC        | 557N       |
      | PostalCode  | 460105     |
    Then I verify financial wealth registration completed successfully
    Then I wait for 8 sec

  Scenario: Verify User can navigate to new goal page
    And I click grow my wealth tab
    Then I wait for 2 sec
    And user click on "Custom your goal" button

  Scenario: Verify User should be able to see the New Goal screen options
    And I verify following texts are displayed
      | Your goal name        |
      | Target amount         |
      | Launch the Simulation |
      | Cancel                |

  Scenario: Verify User should be able to see the alert message with out enter the goal and amount
    And user click on "Launch the Simulation" button
    And I verify following texts are displayed
      | please input valid goal name     |
      | please input valid target amount |

  Scenario: Verify User can add a new goal from savings goal screen
    And I enter details for create the new goal
      | GoalName   | Buy a Home |
      | GoalAmount | 10000      |
    And user click on "Launch the Simulation" button
    And user click on "Easy" button
    And user click on "Setup the Goal" button

  Scenario: Verify User should be able to see Another created goal details
    And I verify following texts are displayed
      | Target amount      |
      | Months to go       |
      | $10,000.00         |
      | 799 months         |
      | Status             |
      | Off track          |
      | Ideal contribution |
      | Start date         |
      | End date           |
      | My Savings         |
    And I scroll down
    And I verify following texts are displayed
      | No active account |
      | Add My Savings    |
      | Back to My Goals  |
    And I scroll down

  Scenario: Verify User can add the second goal with savings plan
    And user click on "Add My Savings" button
    And I enter the balance for this goal amount "${easy.my.goal.amount}"
    Then I wait for 10 sec
    And user click on "Allocate Saving" button

  Scenario: Verify User should be able to see Second goal Allocate Savings screen details
    And I verify following texts are displayed
      | See my new plan based on the updated information. |
      | Target amount                                     |
      | $10,000.00                                        |
      | Before                                            |
      | After                                             |
      | Confirm the Plan                                  |
    And I scroll down
    And user click on "Confirm the Plan" button

  Scenario: Verify User should be able to see Add another goal plan status
    And I verify following texts are displayed
      | Target amount      |
      | Months to go       |
      | $10,000.00         |
      | 176 months         |
      | Status             |
      | Moving at pace     |
      | Ideal contribution |
      | Start date         |
      | End date           |
      | My Savings         |
    And I scroll down
    And I verify following texts are displayed
      | My account       |
      | Back to My Goals |
    And user click on "Back to My Goals" button

  Scenario: Verify User should be able to see created goal details in savings goal page
    And I verify following texts are displayed
      | Buy a Home     |
      | Achieved       |
      | Target         |
      | Moving at pace |
    And user click on "Buy a Home" button
#    Then I wait for 8 sec
#    And I scroll down
#    And I verify following texts are displayed
#      |Bank accounts           |
#      |My account              |
#      |Back to My Goals        |
#    And user click on "Bank accounts" button
#
#  Scenario: Verify User should be able to see my account screen details
#    And I verify following texts are displayed
#      |Saving balance           |
#      |allocated to this goal   |
#      |Monthly                  |
#      |contribution details     |
#      |$5,000.00                |
#      |$0.00                    |
#      |Goals using this account |
#
#  Scenario: Verify User should be able to see created goal status in my account screen
#    And I verify following texts are displayed
#      |Buy a Home                               |
#      |Achieved                                 |
#      |Target                                   |
#      |Months to go                             |
#      |Exceeding                                |
#
#  Scenario: Verify User should be able to see delete pop up for the my account screen
#    And I delete the created goal account type
#    And I verify following texts are displayed
#      |Delete this account?                                             |
#      |Once deleted, the savings record of this account will be removed.|
#      |Yes                                                              |
#      |Cancel                                                           |
#    And user click on "Cancel" button
#
#  Scenario: Verify User should be able to edit the created goal my account type
#    And I edit the created goal my account type
#    And I verify following texts are displayed
#      |Account type                                       |
#      |Bank accounts                                      |
#      |Cash savings                                       |
#      |E-Wallet                                           |
#      |Account name                                       |
#      |Total account value                                |
#      |Monthly contribution                               |
#      |Save                                               |
#    And user click on "Cash savings" button
#    And I enter the monthly contribution amount "${monthly.contribution.amount}"
#    And user click on "Save" button
#    And I verify following texts are displayed
#      |$500.00                                        |
#    And user click on "< My Savings" button
#
#  Scenario: Verify User should be able to EDIT account type successfully
#    Then I wait for 8 sec
#    And I scroll down
#    And I verify following texts are displayed
#      |Cash savings                                    |
#
#  Scenario: Verify User should be able to DELETE account type successfully
#    And user click on "Cash savings" button
#    And I delete the created goal account type
#    And user click on "Yes" button
#    Then I wait for 4 sec
#    And I scroll down
#    And I verify following texts are displayed
#      |No active account       |
#      |Add My Savings          |
#      |Back to My Goals        |



