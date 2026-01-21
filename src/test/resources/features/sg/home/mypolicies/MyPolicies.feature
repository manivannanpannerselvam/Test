 @OnepulseRegression @pulseRegression @MyPolicies

Feature: Verify that user can view his registered policies under My Policies

  @OPUATRegressionSG
  Scenario: Verify that No linked policies information message is displayed
    Given User has pulse app
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | ${Password.text}       |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed home screen
    When I clicks on "My Policies" icon in Home screen
    And I clicks on Proceed button to accept the terms and conditions
    Then User can see the list of linked policies


  Scenario: Verify that user can access his policies from Home screen
    Given User has pulse app
    And user click on "CONTINUE WITH GOOGLE" with Google button
    And I click the "Email"  in Continue with Gmail
      | Emailid  | ${login.id.continue.with.google} |
      | Password | pulsesgqa@123                    |
    Then user should be landed home screen
    When I clicks on "My Policies" icon in Home screen
    And I clicks on Proceed button to accept the terms and conditions
    Then User can see the list of linked policies
    Then Verify the policy details on my policies home screen
    When User clicks on "IN FORCE" button to access the PruSafe COVID Vaccine
    Then User will be landed in Policy Info screen
    And Verify the Policy Info screen UI
    When User clicks on "Benefits & Investment" tab
      ## removing the validation for investment fund as it is not there on UI as on 23/04/2021
    Then User can verify the benefits screen UI
    When User click on "Policy Contract" tab
    Then User can verify the Policy Contract screen UI
    When User clicks on Submit a Claim button
    Then  User can see an authentication pop-up to authenticate the transaction
    When User clicks on Mobile number checkbox
    And User clicks on Send button
    Then User can see OTP verification screen
    When User enters Invalid OTP and clicks on Continue button
      | OTP | 123456 |
    Then User can see that Invalid OTP error message
    And User clicks on Cancel button

