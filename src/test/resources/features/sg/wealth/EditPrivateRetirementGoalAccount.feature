@EditPrivateRetirementGoal @OnePulseRegression @pulseRegression
Feature: Verify wealth registration functionality on one pulse App

  Scenario: Verify User should be able to register on app using email account
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName   | Wealth         |
      | LastName    | Registration   |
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
    Then I navigate to wealth screen
    And I verify following texts are displayed
      |Wealth Channel                        |

  Scenario: Verify User can navigate to terms and condition page
    Then I navigate to finances wealth screen

  Scenario: Verify the terms and condition screen contents
    And I verify following texts are displayed
      |Welcome to Wealth                       |
    And I agree the Terms and Conditions to proceed

  Scenario: Verify User should be able to see the wealth registration screen user fields
    And I verify following texts are displayed
      |Allow us to serve you better by connecting you to your existing policies with Prudential.                                                                      |
      |First Name*                              |
      |Last Name*                               |
      |Date of birth*                           |
      |Last 4 digits of NRIC                    |

  Scenario: Verify User should be able enter details for wealth registration
    And I enter details for wealth profile registration
      | DateOfBirth   | 21/02/1991         |
      | NRIC          | 557N               |
      | PostalCode    | 460105             |

  Scenario: Verify wealth registration screen user fields
    And I verify following texts are displayed
      |Let us know more about you so that we can serve you better.|
      |Gender                                                     |
      |Martial Status                                             |
      |Occupation                                                 |
      |Annual Income                                              |
      |Postal Code                                                |

  Scenario: Verify User should be able to complete the registration successfully
  Then I verify financial wealth registration completed successfully

  Scenario: Verify User can navigate to new goal page
    And I click grow my wealth tab
    And user click on "Prepare for retirement" button

  Scenario: Verify wealth registration screen user fields
    And I verify following texts are displayed
      |Retirement Goal       |
      |Prepare for Retirement|
      |Target retirement age*|

  Scenario: Verify user can set correct retirement age on retirement goal page
    And I enter the "${wealth.retirement.age.field}" value on "${wealth.retirement.age}" one pulse screen
    And user click on "Start" button

  Scenario: Verify user select the Simple lifestyle plan
    And user click on "Simple 0" button
    And user click on "Next" button

  Scenario: Verify Add My CPF Account screen user fields
    And I verify following texts are displayed
      |Add My CPF Account                                  |

  Scenario: Verify user can enter the CPF Account details in Add my cpf screen
    And I enter the "${wealth.cpf.total.value}" value on "${wealth.total.account.value}" one pulse screen
    And I enter the "${wealth.cpf.my.monthly.contribution}" value on "${wealth.my.monthly.contribution}" one pulse screen
    And I enter the "${wealth.cpf.emp.monthly.contribution}" value on "${wealth.employer.monthly.contribution}" one pulse screen

  Scenario: Verify Risk Exposure options
    And user click on ">" button
    And I verify following texts are displayed
      |Cash and/or unspecified                               |
      |I can't stand risk                                    |
      |I'm not a risk taker                                  |
      |I don't like risk too much                            |

  Scenario: Verify user select the I can't stand risk option from risk exposure options list
    And user click on "I can't stand risk" button
    And user click on "Next" button

  Scenario: Verify User should be able to see goal details
    And I verify following texts are displayed
      |My Retirement Plan      |
      |Retirement age          |
      |Target monthly income   |
    And I scroll down
    And I verify following texts are displayed
      |Setup Goal              |
    And user click on "Setup Goal" button

  Scenario: Verify User should be able to see the CREATED goal success message pop up
    And I verify following texts are displayed
      |Congratulations!                         |
      |You have successfully set a goal.        |
      |OK                                       |
    And user click on "OK" button

  Scenario: Verify User should be able to edit the created retirement goal on retirement goal page
    And I edit the created goal
    And I enter the "${wealth.edit.age}" value on "${wealth.edit.age.value}" one pulse screen
    And I click "${wealth.edit.ideal.style}" button on the app
    Then I wait for 8 sec
    And I scroll down
    And user click on "Standard" button
    And user click on "Save" button
    Then I wait for 5 sec
    And I scroll down
    And user click on "Save" button

  Scenario: Verify User should be able to see the EDITED goal success message pop up
    And I verify following texts are displayed
      |Congratulations!                         |
      |You have successfully set a goal.        |
      |OK                                       |
    And user click on "OK" button

  Scenario: Verify User should be able to see delete pop up for the created goal
    And I delete the created goal
    And I verify following texts are displayed
      |Yes           |
      |Cancel        |
    And user click on "Cancel" button

  Scenario: Verify Add My CPF Account screen user fields
    And I verify following texts are displayed
      |Prepare for retirement                 |
      |Target monthly income                  |
      |Monthly contribution needed            |
      |Exceeding                              |
      |Retirement age                         |
    And I scroll down
    And I verify following texts are displayed
      |lifestyle                                    |
      |My Retirement Account                        |
      |CPF                                          |
      |CPF Investment Account                       |
      |+ Add a Retirement Account                   |
      |How much do you need to retire in Singapore >|
      |Back to My Goals                             |

  Scenario: Verify can Add My Retirement Account
    And user click on "+ Add a Retirement Account" button
    And I verify following texts are displayed
      |Add My Private Retirement Account            |
    And I enter the "${wealth.add.cpf.provider}" value on "${wealth.add.retirement.provider}" one pulse screen
    And I enter the "${wealth.add.cpf.total.value}" value on "${wealth.total.account.value}" one pulse screen
    And I enter the "${wealth.add.cpf.monthly}" value on "${wealth.my.monthly.contribution}" one pulse screen
    And user click on "Save" button

  Scenario: Verify user can able to see the Added My Retirement Account in Retirement goal screen
    And I verify following texts are displayed
      |Private retirement account            |
      |Prudential Insurance                  |
    And I scroll down

  Scenario: Verify can able to DELETE the Private Retirement Account in Retirement goal screen
    And user click on "Prudential Insurance" button
    And I delete the created goal account type
    And I verify following texts are displayed
      |Delete this account?                                             |
      |Once deleted, the savings record of this account will be removed.|
      |Yes                                                              |
      |Cancel                                                           |
    And user click on "Cancel" button

  Scenario: Verify Private Retirement Account edit screen user fields
    And I verify following texts are displayed
      |Private Retirement Account            |
      |Prudential Insurance                  |
      |Current plans total balance           |
      |Upper range                           |
      |Average                               |
      |Lower range                           |
      |Investment Breakdown                  |

  Scenario: Verify can able to EDIT the Private Retirement Account in Retirement goal screen
    And I edit the created goal my account type
    And I verify following texts are displayed
      |Update My Private Retirement Account     |
    And I enter the "${wealth.add.cpf.provider}" value on "${edit.wealth.add.retirement.provider}" one pulse screen
    And I enter the "${wealth.add.cpf.total.value}" value on "${edit.wealth.total.account.value}" one pulse screen
    And I enter the "${wealth.add.cpf.monthly}" value on "${edit.wealth.my.monthly.contribution}" one pulse screen
    And user click on "Save" button

  Scenario: Verify user can able to see the EDITED Private Retirement Account in Retirement goal screen
    And I verify following texts are displayed
      |Private retirement account            |
      |AXA Insurance                         |

  Scenario: Verify user can able to DELETE the Private Retirement Account in Retirement goal screen
    And user click on "AXA Insurance" button
    And I delete the created goal account type
    And I verify following texts are displayed
      |Yes           |
    And user click on "Yes" button
    Then I wait for 8 sec
    And I scroll down
    And I verify following texts are displayed
      |Back to My Goals|
    And user click on "Back to My Goals" button

  Scenario: Verify User should be able to see EXCEEDING Status in savings goal screen
    And I verify following texts are displayed
      |Prepare for retirement                   |
      |Achieved                                 |
      |Target                                   |
      |Exceeding                                |
      |Add a New Goal                           |
    And user click on "Prepare for retirement" button

  Scenario: Verify User can able to DELETE the created goal
    And I delete the created goal
    And I verify following texts are displayed
      |Yes           |
      |Cancel        |
    And user click on "Yes" button






