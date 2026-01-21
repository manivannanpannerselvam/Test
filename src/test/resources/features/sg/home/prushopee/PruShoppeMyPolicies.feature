@PruShoppeMyPolicies @OnePulseRegression @pulseRegression @sanityTest
Feature: Verify Pru Shoppe My Policies functionality on one pulse App

  Scenario: Verify user can login using CONTINUE WITH GOOGLE option
    Given User has pulse app
    And user click on "CONTINUE WITH GOOGLE" with Google button
    And I click the "Email"  in Continue with Gmail
      | Emailid  | ${prushopee.policy.login.id} |
      | Password | ${proshopee.text}               |
    Then user should be landed to "Home" screen

  Scenario: Verify user can access his policies from Pru Shoppe My Policies screen
    And I click on pru shoppe button on the home page
    And I click on my policies tile on prushoppe screen
    And I verify following texts are displayed
      | By accessing PRUShoppe                                                 |
      | I confirm that I have read, understood, and agree to the Terms of Use. |
      | Back                                                                   |
      | Proceed                                                                |
    And user click on "${prushoppe.proceed.txt}" button
    Then I wait for 5 sec
    Then User can see the list of linked policies
    When User clicks on "IN FORCE" button to access the PruSafe COVID Vaccine
    Then User will be landed in Policy Info screen
    And Verify the Policy Info screen UI
    When User clicks on "Benefits & Investment" tab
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


