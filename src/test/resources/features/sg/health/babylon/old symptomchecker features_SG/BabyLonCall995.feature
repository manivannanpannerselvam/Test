#@babylonCall995  @OnepulseRegression @pulseRegression @OPUATRegressionSG @ignore
Feature: Verify the BabyLon call 995 flow on Pulse Health & Wealth app


  Scenario: User should be able to login on app with correct credentials and the BabyLon call 995 flow must be verified
    Given User has pulse app
    And I assign "${Babylon.call}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | ${Password.text}       |
    And User clicks on signin button
  #  Then I wait for 59 sec
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    # Then I wait for 6 sec
#    Then I click skip button
#    And I navigate to Babylon Page and Accept TermsAndCondition
    And I navigate to Babylon Symptoms Page
#    Then change personal details
#    Then I enter babylon registration details
#      | FirstName | Pulse |
#      | LastName  | QA    |
#      | Gender    | Male  |
#      | DOB         | 3-August-1972    |
#    And I confirm the registration
  #  Then I wait for 6 sec
#    When user clicks on Health link
#    When user clicks on 'Feeling Unwell' link
#    When user clicks on 'Continue' if it comes
#    When user clicks on Babylon 'Get Started' link if it comes
#    When user clicks on Babylon 'Confirm' link if it comes
    Then I enter "Suicide" symptoms on Babylon screen And select "Thinking about ending your life."
    Then I wait for 2 sec
#    When user enters the symptom in Babylon
#    Then user clicks on bot suggestion
    Then I verify following conditions are displayed
      | I’m sorry you’re having thoughts of self-harm or suicide. I’m stopping your assessment as this is beyond my capability. You can talk to someone from the Samaritans of Singapore (SOS) at 1800-221 4444. If this is an emergency, call 995 immediately. Please know you’re not alone.  |
    Then I close the babylon symptoms checker screen
#    Then I close the babylon Screen
#    When user clicks on 'Feeling Unwell' link
#    When I navigate to Health Page and check symptoms
    Then user views chat history
    Then I sign out from pulse app

