@Legal @OnepulseRegression @pulseRegression @OPUATRegressionSG

Feature: Verify legal and legacy on One Pluse App

  Scenario: User should be able to login on app with correct credentials using "Continue with Gmail"
    Given User has pulse app
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}   |
      | Password | ${Password.text} |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed home screen
#    And I click the pulsemate pop up in Customerconnect screen



  Scenario: Verify the Terms and condition should be displayed
   # And I click the pulsemate pop up in Customerconnect screen
    Then I wait for 5 sec
    And I click the Account icon in Home screen
    And I click the Legacy and Privacy in Account screen
    Then I verify following texts are displayed in terms and condition screen
      | ${Terms.conditions.text} |
      | ${Privacy.Notice.text}   |
      | ${Regulatory.text}       |
   #   | ${Appversion.text}       |
#
  Scenario: Verify the Privacy screen should be displayed
    And I click the Privacy icon in legal screen
    And I click the pulse icon in Account screen
    And I click the Back icon in pulse screen
    And I click the Back icon in Privacy Notice
#
  Scenario: Verify the Regulator screen should be displayed
   # And I click the pulsemate pop up in Customerconnect screen
    And I click the Regulatory icon in legal screen
  #  And I click the clinical safety icon in Account screen
    And I click the Babylons  icon in Account screen
    Then I verify following texts are displayed in terms and condition screen
      | ${Clinicalsafety.text}          |
      | ${AI.in.Healthcare.text}        |
      | ${Localisation.text}            |
      | ${Privacy.Data.Protection.text} |
      | ${Raising.Concerns}             |
    And I click the clinical safety icon in Account screen
    Then I wait for 8 sec
    And I click the Back icons in pulse screen




