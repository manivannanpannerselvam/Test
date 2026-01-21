@PruCovid19Protection @OnePulseRegression @pulseRegression
Feature: Verify Pru Safe Covid-19 Cover functionality on one pulse App

  Scenario: Verify User should be able to register on app using email account
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName | PruSafe        |
      | LastName  | CovidCover     |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I click skip button
    Then I wait for 15 sec
    Then user should be landed to "Home" screen
    #Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the PRU Shoppe screen
    And I click on pru shoppe button on the home page
    And I verify following texts are displayed
      | By accessing PRUShoppe                                                                   |
      | I confirm that I have read, understood and agree to the Privacy Notice and Terms of Use. |
      | Back                                                                                     |
      | Proceed                                                                                  |
    And user click on "${prushoppe.proceed.txt}" button
    Then I wait for 5 sec
    And I scroll to the end of the prushoppe screen
    Then I click on pru covid19 protection tile on prushoppe screen

  Scenario: Verify User should be able to see the PRUSafe COVIDCover screen options
    Then I wait for 5 sec
    And I verify following texts are displayed
      | Covid19 Protection                                                                                                                                                                                               |
      | NEWPLAN                                                                                                                                                                                                          |
      | Php 20,000 lump sum benefit in case of Death                                                                                                                                                                     |
      | Php 800 Daily Hospital Income benefit for confinement due to injury or illness                                                                                                                                   |
      | Php 1,000 Long Term Hospitalization benefit for same injury/illness for each day of confinement beyond 30 days                                                                                                   |
      | View More Packages                                                                                                                                                                                               |
      | Show More                                                                                                                                                                                                        |
      #|Show Less                                                                             |
      | Pursuant to Section 25(5) of the Insurance Act (Cap. 142), you are required to disclose, fully and faithfully, all the facts which you know or ought to know, otherwise you may receive nothing from the policy. |
    And I verify following texts are displayed
      | NRIC/FIN             |
      | Full Name(Principal) |
      | Gender               |
      | Date of birth        |

  Scenario: Verify User should be able to see the PRUSafe COVIDCover screen options
    And I scroll down
    And I verify following texts are displayed
      | Address                 |
      | Country Code            |
      | Mobile Phone Number     |
      | Email                   |
      | Nationality of customer |
      | Country of Birth        |
      | Residency Status        |
    And I scroll up

  Scenario: validate the nric number through singpass
    Given I scroll up
    Then I wait for 5 sec
    Then I click on singpass button
    Then I login to the singpass app for nric number "${prushopee.nric.number}"

  Scenario: Verify User should be able to see the My Info Consent screen and proceed
    And I verify following texts are displayed
      | This digital service is requesting the following information from Singpass, for the purpose of |
      | NRIC/FIN                                                                                       |
      | Name                                                                                           |
    And I scroll down
    Then I verify following buttons are displayed
      | Cancel  |
      | I Agree |
    And I click "${pru.i.agree}" button on the app
    Then I wait for 5 sec
    And I scroll down

  Scenario: Verify User should be able to select country of birth & Residency status
    Then User enter the country of birth
    Then User select the country of residence "${country.of.residence}"

  Scenario: Verify User should be able to select lived outside singapore for past 5 year
    And I scroll down
    And I click "${pru.past.stay}" button on the app
    And user click on "Yes" button
    And I scroll down

  Scenario: Verify User should able to see Payment summary details
    And I scroll down
    And I verify following texts are displayed
      | Press add more member, if you like to add family members to this policy. |
      | Add More Member                                                          |
      | Payment Summary                                                          |
      | Total Cost                                                               |

  Scenario: Verify User verify All 3 Terms and conditions
    And I scroll down
    And I click "${terms.covid19.protection}" button on the app
    Then I wait for 5 sec

  Scenario: Verify User should be accept All 3 Terms and conditions and proceed
    And I scroll down
    And user click on "${prushoppe.proceed.capital.txt}" button
#Defect PCAONEPULSE-19620
  Scenario: Verify User should be able to see the PRUSafe COVIDCover screen options
    Then I wait for 5 sec
    And I verify following texts are displayed
      | Congratulations!                                                                   |
      | Your policy registration is complete. Please check your coverage details on PULSE. |
      | Your proposal number is                                                            |
      | Enjoy the following great features in PULSE:                                       |
      | Health Assessment & Symptom checker                                                |
      | My Policies                                                                        |
      | Health Content                                                                     |
      | Done                                                                               |
    And user click on "Done" button



