@OptionalWealthRegistration @OnePulseRegression @pulseRegression @wealth
Feature: Verify wealth registration functionality with negative optional scenarios on one pulse App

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
      |Learn Investing Basics                |
      |Wealth                                |
      |Care about your finances              |

  Scenario: Verify User can navigate to terms and condition page
    Then I navigate to finances wealth screen

  Scenario: Verify the terms and condition screen contents
    And I verify following texts are displayed
      |Welcome to Wealth                                                                      |
      |By checking this box                                                                   |
      |I confirm that I have read, understood and agree to the                                |
      |Terms of Use                                                                           |
      |Privacy Notice                                                                         |
      |I acknowledge that                                                                     |
      |(i) all products and services offered through Wealth are made by Prudential Assurance Company Singapore (Pte) Limited (“Prudential”), and not by Pulse Ecosystems Pte Ltd (“PulseCo”) which provides the Pulse app; |
      |(ii) I have entered into the modules presented by Prudential;                          |
      |(iii) PulseCo is an introducer and not a distributor of Prudential products. PulseCo cannot give advice or provide any recommendation on any Prudential Products or arrange any contract of insurance in respect of life policies, other than to the extent of carrying out introducing activities. PulseCo does not receive any fee from any sale of Prudential products through the introduction.|
    And I agree the Terms and Conditions to proceed

  Scenario: Verify User should be able to see the wealth registration screen user fields
    And I verify following texts are displayed
      |Allow us to serve you better by connecting you to your existing policies with Prudential.                                                                      |
      |First Name*                              |
      |Last Name*                               |
      |Date of birth*                           |
      |Last 4 digits of NRIC                    |

  Scenario: Verify User should be able enter details for wealth registration
    And I enter details for optional value wealth profile registration
      | DateOfBirth   | 21/02/1991         |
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
    Then I verify financial wealth registration completed successfully with SKIP option
    And user click on "< Wealth" button

  Scenario: Verify user can able to login second time using registered wealth credentials
    And I logout from onepulse app
    And I login again with registered wealth credentials
      | Password    | Pas$1234       |
    And User clicks on signin button
    Then I verify user can navigate to wealth policy page


