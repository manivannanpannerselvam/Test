@WealthCallMeBack @OnePulseRegression @pulseRegression @wealth
Feature: Verify wealth Call me back functionality on one pulse App

  Scenario: Verify User should be able to register on app using email account
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName   | Wealth         |
      | LastName    | Callmeback     |
      | Email       | ${PULSE_EMAIL} |
      | Password    | Pas$1234       |
    And taps on continue "Sign_Up" button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I click skip button
    Then I wait for 15 sec
    Then user should be landed to "Home" screen
    #Then I handle the pulse mate popup

  Scenario: Verify User should be able to navigate to wealth page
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

  Scenario: Verify User can navigate to Call me back screen
    Then I scroll down
    And user click on "Call me back" button
    And I verify following texts are displayed
      |Please contact me by                                |
      |Call by Agent                                       |
      |Email                                               |
      |Select call-back purpose                            |
      |Interested in a policy                              |
      |Preferred phone number*                             |
      |Type your message                                   |
      |By submitting this form, I confirm that I have read,|
      |understood and given my                             |
      |consent                                             |
      |Send                                                |

  Scenario: Verify User should be able to see Call me back purpose dropdown options
    And user click on "Interested in a policy" button
    And I verify following drop down texts are displayed
      |Interested in a policy                  |
      |I have a Policy and want to add benefits|
      |Family and Inheritance planning         |
      |Retirement Planning                     |
      |Starting to Invest                      |
      |General Support                         |
    And I select the call back purpose dropdown

  Scenario: Verify User should be able to complete the appointment using call by agent tab
    And I enter details for schedule the call me back option
      | Phone   | 81069586         |
      | Message | Call me back     |
    And user click on "Send" button

  Scenario: Verify User can navigate to Call me back Email screen from PRUShield plan
    Then I wait for 10 sec
   # And I select the wealth "${wealth.selected.product}" product
   # And user click on "I'm interested" button
   # And I verify following texts are displayed
   #   |Call me back            |
    And user click on "Call me back" button
    And user click on "Email" button
    And I verify following texts are displayed
      |Call by Agent                                       |
      |Email                                               |
      |Select call-back purpose                            |
      |Interested in a policy                              |
      |Preferred email*                                    |
      |Type your message                                   |
      |By submitting this form, I confirm that I have read,|
      |understood and given my                             |
      |consent                                             |
      |Send                                                |

  Scenario: Verify User should be able to see Email tab purpose dropdown options
    #And user click on "Manage the unexpected" button
    And user click on "Interested in a policy" button
    And I verify following drop down texts are displayed
      |Interested in a policy                  |
      |I have a Policy and want to add benefits|
      |Family and Inheritance planning         |
      |Retirement Planning                     |
      |Starting to Invest                      |
      |General Support                         |
    And I select the call back purpose dropdown

  Scenario: Verify User should be able to complete the appointment using email tab
    And I accept the terms consent
    And user click on "Send" button

  #Scenario: Verify User should be able to see call back requested status
  #  And I verify following drop down texts are displayed
  #    |Call back requested                |







