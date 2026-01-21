@FileValidation @OnePulseRegression @pulseRegression
Feature: Verify User should be able see all available documents in All My Files screen

  Scenario:Verify User should be able to navigate to Consultation Summary and see all available Files
    Given User has pulse app
    And I assign "${onepulse.login.id.mydoc}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | Pas$1234       |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen
    When I navigate to medical records screen
    Then User verify following texts are displayed in medical records screen
      | Consultation History |
      | All My Files         |
    When I click on Consultation History link
    And I verify following texts are displayed
      | Consultation History |
    And I click on Consultation History screen back button

   Scenario:Verify User should be able to see the Referral,Prescription and eMC Documents
     When I click on All My Files link
     And I verify following texts are displayed
       | All My Files         |
     Then User verify following documents are displayed in All My Files Screen
      | Referral-11th-January-2021-KJRYIP3Q2BRB.pdf     |
      | Prescription-11th-January-2021-KJRYHM3H2BRB.pdf |
      | eMC-11th-January-2021-13980.pdf                 |
    And I click on Consultation Summary back button

