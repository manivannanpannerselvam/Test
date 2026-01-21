@OnePulseRegression @iOSdropDownTest @myCoverage @iOSdropDownTest @myCoverage @ignore


Feature: Verify that user can Add Policy Details

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 10 sec
    Then I change the language as required on registration page
    And I click the Sign in link
    Then I verify below language options on toggle bar as per specified lbu on login page

  Scenario: login to the app with correct credentials using "Continue with Email"
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen


  Scenario: User should be able to access My Coverage
    When I scroll down the screen
    And I click on "My Coverage" button
    Then Verify the Permission popup message
      |${myCoverage.permission}|
      |${myCoverage.permission.proceed1}|
      |${myCoverage.permission.proceed2}|
      |${myCoverage.permission.button}|
    When I click on "Proceed" button
    Then User verify following texts are displayed in My Coverage screen
      |${myCoverage.title}|
      |${myCoverage.information}|
      |${myCoverage.InformationDescription}|
    When I click on "Link Policy" button


    Scenario: Verify the Policy Details screen
      Then User verify following texts are displayed in My Coverage screen
        |${myCoverage.policyNumber.title}|
        |${myCoverage.policyNumber.description}|
#        Add text field sample text & field name as required
        |${myCoverage.policyNumber.textField}|
        |${yCoverage.InformationDescription}|



      Scenario: Verify the error message when the Policy Number is blank
        When I click on "Save" button
        Then I verify the error message
          |${myCoverage.policyNumber.errorMessage}|


    Scenario: Verify the error message when the Cancel Button
        When I click on "Cancel" button
        Then user should be landed to "Home" screen

    Scenario: Verify the Permission message does not appear during subsequent access
        When I scroll down the screen
        And I click on "My Coverage" button
        And I wait for 2 sec
        When I click on "Link Policy" button


  Scenario: Verify the error message when the Policy Number is invalid or incorrect
    When I enter "1234" as the Policy number
    And I click on "Save" button
    Then I verify the error message
      |${myCoverage.policyNumber.errorMessage}|


#    Requires a valid Policy number to proceed
    Scenario: Verify user can Save the Policy details