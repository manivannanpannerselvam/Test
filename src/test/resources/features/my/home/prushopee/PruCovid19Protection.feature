@my_covid19 @OnePulseRegression @pulseRegression @OPUATRegressionMY @prushoppe
Feature: Verify Pru Safe Covid-19 Cover functionality on one pulse App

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


  Scenario: Verify User should be able to see the PRU Shoppe screen
    And I click on pru shoppe button on the home page
    And I verify following texts are displayed
      | ${pru.shoppe.my.receiving.service.text} |
      | ${pru.shopee.privicy.policy.text}       |
      | ${pru.shopee.term.conditions.text}      |
    And I verify the following texts "Pru Shopee Screen" in Screen
      | ${myCoverage.policyNumber.cancelButton} |
      | ${prushoppe.proceed.txt}                |

  Scenario: Verify User should be able to see the PRUSafe COVIDCover screen options
    Then I click on Proceed button on prushoppe screen
    Then I wait for 5 sec
    Then I click on pru covid19 campaign tile on prushoppe screen for malaysia
    Then I wait for 5 sec
    And I verify following texts are displayed
      | ${my.covid19.hospitalization.text}      |
      | ${my.covid19.for.pru.malaysia.customer} |
      | ${my.covid.19.benefit.offered}          |
      | ${my.covid19.hospital.assistence}       |
    And I verify the following texts "Covid 19" in Screen
      | ${my.self.text} |
      | ${family.text}  |
    And I verify following texts are displayed
      | ${my.covid19.disclosure.text.1} |
      | ${my.covid19.disclosure.text.2} |
      | ${my.covid19.disclosure.text.3} |
      | ${my.covid19.disclosure.text.4} |
      | ${my.covid19.disclosure.text.5} |
      | ${my.covid19.disclosure.text.6} |
      | ${my.covid19.disclosure.text.7} |
    And I scroll down
    And I verify following texts are displayed
#      | ${my.covid19.disclosure.text} |
      | ${my.name.as.nric.text}      |
      | ${my.prushoppee.gender.text} |
      | ${my.covid19.dob}            |

  Scenario: Verify User should be able to see the PRUSafe COVIDCover screen options
    And I scroll down
    And I verify following texts are displayed
      | ${my.residential.text}     |
      | ${my.country.of.residence} |
      | ${my.resedential.status}   |
      | ${email.text}              |
    And I scroll down
    And I verify following texts are displayed
      | ${my.country.code}           |
      | ${my.mobile.phone.number}    |
      | ${my.referral.code}          |
      | ${my.covid19.agreement.text} |
    And I verify proceed button is displayed on pru shoppe screen
#    And I verify the following texts "Covid 19" in Screen
#      | ${prushoppe.proceed.capital.txt} |
