@Dietician_my @OnePulseRegression @pulseRegression @OPUATRegressionMY
Feature: Verify Dietician Flow for nutritionist functionality on one pulse App

## add negative test once it is implemented defect#PCAONEPULSE-21033
  Scenario: Verify the Home screen validation using "Continue with Email"
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 2 sec
    Then I navigate to pulse registration page and select the lang on toggle bar then click on continue with email button
    When user enters registration details
      | FirstName | Diet           |
      | LastName  | Test           |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 2 sec
    Then I click skip button
    Then user should be landed to "Home" screen
    Then I wait for 4 sec

  Scenario: Verify User should be able to navigate to Dietician page
    Then I click the Health icon in Home screen
    Then I click the Dietician in Health Screen

  Scenario: Select the expert type as doctor and navigate to next screen
    Then I verify following text is displayed in dietician screen
      | ${choose.expertise.text} |
      | ${select.expert.type}    |
      | ${what.expert.text}      |
    And I clicks on "${nutritionist.text}" in app screen
    And I click the continue button
    Then I wait for 2 sec
    Then I verify following text is displayed in dietician screen
      | ${what.isyour.service.num.text} |
      | ${complete.details.text}        |
    Then I verify following edit field sample text in dietician screen
      | ${enterservice.num.text}         |
      | ${entername.of.institution.text} |
    And I assign value to following variables
      | service num | 10       |
      | issuing org | test org |
    And I enter following details in dietician screen
      | ${service.num.text} | ${service num} |
      | ${issuing.org.text} | ${issuing org} |
      | ${valid.till.text}  | 01-01-2030     |
    And I click on field label "${valid.till.text}" to close keyboard on dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to specialisation page
    Then I verify following text is displayed in dietician screen
      | ${what.isyour.specialisation} |
      | ${specility.to.provide}       |
      | ${choose.list.text}           |
    Then I verify following specialisation options are displayed in dietician screen
      | ${mental.health.text}     |
      | ${psychologist.text}      |
      | ${general.physician.text} |
    Then I enter "${physician.text}" speciality on specilisation screen And select "${general.physician.text}"
    And I click the continue button
    And I verify following text is displayed in dietician screen
      | ${enter.super.specialisation.text} |
      | ${other.specialisation.text}       |
    And I assign value to following variables
      | specialisation | Clinical Cardiology |
    And I enter following details in dietician screen
      | ${enter.super.specialisation.text} | ${specialisation} |
    And I click on field label "${enter.super.specialisation.text}" to close keyboard on dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Educational Details page
    And I verify following text is displayed in dietician screen
      | ${education.details.text} |
      | ${add.degree.text}        |
    And I verify following edit field sample text in dietician screen
      | ${enter.degree.name.text}      |
      | ${enter.field.of.study.text}   |
      | ${institution.name.enter.text} |
    And I enter following details in dietician screen
      | ${degree1.text}    | MBBS            |
      | ${year.text}       | 2001            |
      | ${university.text} | test university |
    Then I enter following details in edit text field in dietician screen
      | ${enter.field.of.study.text} | physician |
    And I click on field label "${education.details.text}" to close keyboard on dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Add experience page
    And I verify following text is displayed in dietician screen
      | ${add.experience.txt}       |
      | ${share.experience.details} |
    And I verify following edit field sample text in dietician screen
      | ${enterHospital.text} |
    Then I enter following details in edit text field in dietician screen
      | ${profile.title.text} | Test |
    And I enter following details in dietician screen
      | ${experience1.text} | Test University |
    Then I enter following details in edit text field in dietician screen
      | ${enterLocation.text} | ${country.name} |
    And I Enter the "Start Date" in "10" in dynamic start date Experience screen
    And I Enter the "End Date" in "10" in dynamic End date Experience screen
    And I Enter the "Start Date" in "2010" in dynamic start years Experience screen
    And I Enter the "End Date" in "2030" in dynamic End years Experience screen
    And I click on field label "${add.experience.txt}" to close keyboard on dietician screen
    Then I click on checkbox next to text "${currently.praticing.here}" in dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Services Offered page
    And I verify following text is displayed in dietician screen
      | ${public.profile.tex} |
    And I assign value to following variables
      | service offered | MBBS DOCTOR |
    And I enter following details in dietician screen
      | ${service.offered.text} | ${service offered} |
    And I click on field label "${service.offered.text}" to close keyboard on dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to achievement and awards screen
    And I verify following text is displayed in dietician screen
      | ${achievement.award.text}   |
      | ${add.seminar.details.text} |
    And I enter following details in edit text field in dietician screen
      | ${enter.title.award.text} | TEST award |
      | ${enter.org.name.text}    | Test       |
    And I enter following details in dietician screen
      | ${year.text} | 2020 |
    And I click on field label "${add.seminar.details.text}" to close keyboard on dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Seminar(s) Attended page
    And I verify following text is displayed in dietician screen
      | ${seminar.attended.text} |
      | ${add.seminar.details}   |
    And I enter following details in edit text field in dietician screen
      | ${enter.seminar.title} | TEST seminar |
      | ${enterLocation.text}  | SINGAPORE    |
    And I enter following details in dietician screen
      | ${year.text} | 2020 |
    And I click on field label "${seminar.attended.text}" to close keyboard on dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to linked clinic page
    Given I verify following text is displayed in dietician screen
      | ${linked.clinic.text}   |
      | ${add.clinic.info.text} |
    And I enter following details in edit text field in dietician screen
      | ${enter.name.of.clinic} | clinic1   |
      | ${enterLocation.text}   | SINGAPORE |
    And I click on field label "${linked.clinic.text}" to close keyboard on dietician screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Take a Picture page
    Given I verify following text is displayed in dietician screen
      | ${about.you.text}             |
      | ${profile.photo.text}         |
      | ${takephoto.instruction.text} |
    Then I verify following profile photo options are displayed in Dietician Screen
      | ${uploadfile.text}  |
      | ${takepicture.text} |
    And I clicks on "${takepicture.text}" in app screen
    And I give camera permission
    Then I take picture from Camera
    And I click the continue button
    Then I wait for 3 sec
    Then I verify following text is displayed in dietician screen
      | ${confirmdetails.text}  |
      | ${confirmdetails.text2} |
      | ${service num}          |
      | ${issuing org}          |
      | ${specialisation}       |
      | ${service offered}      |
    And I scroll down
    Then I wait for 2 sec
    And I click Agree button "Terms and Conditions" confirm screen
    And I clicks on "Terms and Conditions" text in app screen

  Scenario: Verify User should be able to navigate to schedule Calendar page
    Then I wait for 5 sec
    And I verify following text is displayed in dietician screen
      | ${conversation.history.text} |
      | ${no.appointmnt.now.text}    |
    Then User verify following dynamic texts are displayed in Dietician screen
      | ${click.manage.your.availibility.text} |
    And I clicks on "${schedule.cal.text}" in app screen
    And I verify following text is displayed in dietician screen
      | ${calendar.text} |
    And I Select the Date in calendar field
    And I click the Select Your Availability icon in calendar screen
    And I clicks on "11:00 AM" in app screen
#    And I clicks on "Calendar" Image in app screen
#    And I clicks the conversation History icon in app screen
