@DocOnCall @OnepulseRegression
Feature: Verify Doctor On Call functionality on Malaysia one Pulse app

  Scenario: Verify User should be able to login the app using registered email account
    Given User has pulse app
    And I assign "${onepulse.login.id.doc}" to variable "PULSE_EMAIL"
    When I select "${My.country.name}" from country dropdown
    When user enters credentials
      | UserName | ${PULSE_EMAIL}       |
      | Password | Pulsetest@1010       |
    And User clicks on signin button
    Then I wait for 10 sec

  Scenario: Verify user can navigate to doctor on call online consultation screen
    Then I clicks on Health button
    And I scroll down
    Then I navigate to doctor on call online consultation screen

  Scenario: Verify User can able to see calling options
    And I verify following texts are displayed
      |Video Call|
      |Audio Call|

  Scenario: Verify User can select the video call option and proceed
    And I verify following texts are displayed
      |How would you like us to start the call?|
    And I click video call option button on the app
    And I verify following texts are displayed
      |You are a Prudential customer! Start your free consultation! |
    And user click on "OK" button

  Scenario: Verify User should be able to see the payment screen fields
    And I verify following texts are displayed
      |Payment                                 |
      |Teleconsultation                        |
      |Payment Method                          |
      |Credit/Debit Card                       |
      |Voucher                                 |
      |Total Amount                            |
    And I click "${payment.voucher.option}" button on the app
    And user click on "Expired on 01 Oct 2020" button
    Then I wait for 2 sec
    And I click on Continue button

  Scenario: Verify User should be able to enter the symptoms
    And I verify following texts are displayed
    |Please enter any symptoms you have|
    And I enter the "${doc.enter.symptoms.text}" value on "${doc.enter.symptoms.value}" one pulse screen
    And user click on "Submit" button

  Scenario: Verify User should be able to see the Consultation Status screen fields
    And I verify following texts are displayed
      |Consultation Status                                                               |
      |Request Sent!                                                                     |
      |Waiting for Doctor’s confirmation…                                                |
      |Please Note!                                                                      |
      |1. Make sure you are in an area where your device has good Internet connection.   |
      |2. Once the request for consultation is sent, it cannot be recalled or cancelled. |
    And I click "${doc.consultation.status.back}" button on the app





