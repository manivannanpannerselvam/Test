@heartHealth_my @OnePulseRegression @pulseRegression @OPUATRegressionMY @prushoppe
Feature: Verify Pru heart health functionality on one pulse App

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

  Scenario: Navigate to PRU Shoppe screen
    And I click on pru shoppe button on the home page

  Scenario: Verify User should be able to see the heart health screen options
    Then I click on Proceed button on prushoppe screen
    Then I wait for 5 sec
    Then I click on pru simple care heart health package tile on prushoppe screen
    Then I wait for 5 sec
    And I verify following texts are displayed
      | ${heart.health.package.text} |
      | ${heart.health.info.1}       |
      | ${heart.health.info.2}       |
      | ${heart.health.info.3}       |
      | ${heart.health.info.4}       |
    And user click on following button "${show.more.text}" on prushoppe screen
    And I verify following texts are displayed
      | ${heart.health.info.5} |
      | ${heart.health.info.6} |
      | ${heart.health.info.7} |
      | ${heart.health.info.8} |
      | ${heart.health.info.9} |
    And user click on following button "${show.less.text}" on prushoppe screen
    And I verify following texts are displayed
      | ${infectious.disease.disclosure.text.1} |
      | ${infectious.disease.disclosure.text.2} |
      | ${infectious.disease.disclosure.text.3} |
      | ${infectious.disease.disclosure.text.4} |
      | ${infectious.disease.disclosure.text.5} |
      | ${infectious.disease.disclosure.text.6} |
      | ${infectious.disease.disclosure.text.7} |
    And I verify following texts are displayed
      | ${your.details.text} |
#      | ${scan.your.id.text} |
#      | ${nric.no.text}      |
    And I scroll down
    And I verify following texts are displayed
      | ${id.no.text}                     |
      | ${my.name.as.nric.text}           |
      | ${infectious.disease.gender.text} |
      | ${infectious.disease.dob}         |

  Scenario: Verify User should be able to see the heart health Screen options
    And I verify following texts are displayed
      | ${my.residential.text}     |
      | ${my.country.of.residence} |
      | ${my.resedential.status}   |
      | ${email.text}              |
      | ${my.country.code}         |
      | ${my.mobile.phone.number}  |
      | ${my.referral.code}        |
    And I scroll down
#    And I verify following texts are displayed
#      | ${payment.summary.text}   |
#      | ${insurance.premium.text} |
#      | ${total.premium.text}     |

  Scenario Outline: Verify User should be able to see the heart health term and condition
    Given User accept the term and conitions "<T&C>" in infectious disease cover Screen
    Examples:
      | T&C                   |
      | ${heart.health.tnc.1} |
      | ${heart.health.tnc.2} |


  Scenario: scroll the page down
    Given I scroll down

  Scenario Outline: Verify User should be able to see the heart health term and condition
    Given User accept the term and conitions "<T&C>" in infectious disease cover Screen
    Examples:
      | T&C                   |
      | ${heart.health.tnc.3} |
      | ${heart.health.tnc.4} |
      | ${heart.health.tnc.5} |


  Scenario: verify that user can see agreement and proceed button
    And  User accept the term and conitions "${heart.health.tnc.7}" in infectious disease cover Screen
    And I scroll down
    Given I verify following texts are displayed
      | ${heart.health.tnc.6}            |
      | ${heart.health.tnc.6.1}          |
      | ${heart.health.tnc.6.2}          |
      | ${heart.health.tnc.6.3}          |
      | ${heart.health.tnc.6.4}          |
      | ${heart.health.tnc.6.5}          |
      | ${heart.health.tnc.6.6}          |
      | ${heart.health.tnc.7.1}          |
      | ${heart.health.tnc.7.2}          |
      | ${heart.health.tnc.7.3}          |
#      | ${heart.health.tnc.7.4}          |
      | ${heart.health.agreement.text.1} |
      | ${heart.health.agreement.text.2} |
      | ${heart.health.agreement.text.3} |
      | ${heart.health.agreement.text.4} |
      | ${heart.health.agreement.text.5} |
      | ${heart.health.agreement.text.6} |
      | ${heart.health.agreement.text.7} |
    And I verify proceed button is displayed on pru shoppe screen
#    And I verify the following texts "heart health" in Screen
#      | ${prushoppe.proceed.capital.txt} |
