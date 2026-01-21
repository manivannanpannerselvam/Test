@familyVaccine_my @OnePulseRegression @OPUATRegressionMY

Feature: Verify that user can manage events via the Family Vaccine Vaccine Calendar feature

  Scenario: User should be able to register on app with correct credentials using "Continue with Email"
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    Then I wait for 2 sec
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 2 sec
    Then I navigate to pulse registration page and select the lang on toggle bar then click on continue with email button
    Then I wait for 2 sec
    When user enters registration details
      | FirstName | testAutomation |
      | LastName  | testAutomation |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 2 sec
    Then I click skip button
    Then user should be landed to "Home" screen
    Then I wait for 4 sec

  Scenario: User should be able to access my family vaccination calendar
    Given I clicks on Health button
    Then I wait for 2 sec
    Then I click on vaccine calendar tile
    Then I wait for 2 sec
    Then User verifies following texts are displayed in Vaccine Calendar screen
      | ${vaccineCalendar.title}       |
      | ${vaccineCalendar.description} |


  Scenario: Verify the user can Add Vaccine Information
    When I click on Add more button in Vaccine Calendar screen
    And I wait for 2 sec
    Then User verifies following texts are displayed in Vaccine Calendar screen
      | ${vaccineCalendar.addMore.Title}    |
      | ${vaccineCalendar.addMore.relation} |
      | ${vaccineCalendar.addMore.name}     |
      | ${vaccineCalendar.addMore.dob}      |
    Then User verifies following buttons are displayed in Vaccine Calendar screen
      | ${vaccineCalendar.addMore.cancelButton} |
      | ${vaccineCalendar.addMore.saveButton}   |

  Scenario: enter information on add vaccination popup
    And I assign value to following variables
      | relation | Child       |
      | name     | testing_one |
    Then I add following information in Vaccine Calendar add information screen
      | Name     | ${name}     |
      | Relation | ${relation} |
    Then I wait for 2 sec
    And I click on "${vaccineCalendar.addMore.saveButton}" button in Vaccine Calendar screen


  Scenario: Verify the added item displayed on the Vaccine Schedule screen
    Given I wait for 2 sec
    Then User verifies following dynamic texts are displayed in Vaccine Calendar screen
      | ${relation} |
      | ${name}     |
    Then I click on "${name} ${relation}" button in Vaccine Calendar screen
    And I click on "${vaccineCalendar.continue.button}" button in Vaccine Calendar screen
    Then I wait for 2 sec
    Then User verifies following texts are displayed in Vaccine Calendar screen
      | ${vaccineCalendar.select.child.text} |
      | ${vaccine.text}                      |
#      | ${next.vaccine.due.text}             |
    Then User verifies following dynamic texts are displayed in Vaccine Calendar screen
      | ${name} |

  
  