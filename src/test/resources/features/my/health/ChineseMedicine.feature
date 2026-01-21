@OnePulseRegression @ChineseMedicine @OPUATRegressionMY


Feature: Verify that user can access Chinese Medicine feature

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
      | FirstName | TestFirstName |
      | LastName  | testAutomation |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 2 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | ${registration.mobile.number} |
    And I click the continue button
    And I choose my wellness goals under wellness plan screen
    And I click the continue button
    And I click the date in Date of Birth field
    And I click the Done icon
    And I click the continue button
    And I select the  Male icon
    And I click the continue button
    And I enter my height and weight details
    And I click on Calculate BMI button
    And I click the continue button
    And I select the "How active are you?" in doing exercise
    And I click the continue button
    And I select my favorite food dietary
    And I click the continue button
    And I answer as "Yes" to "Any Food allergies?"
    And I click the continue button
    And I verify that "Tracking your activity is trending" is displayed
    And I click on connect Later button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    Then I click skip buttons
    Then user should be landed to "Home" screen


   Scenario: User should be able to access Chinese Medicine screen
    When I clicks on Health button
    And I click on Chinese Medicine button
    Then User verify following texts are displayed in Chinese Medicine screen
      | ${chineseMedicine.welcomeMessage}   |
      | ${FirstName}                   |
      | ${chineseMedicine.statement}        |
      | ${chineseMedicine.pruLife}          |
      | ${chineseMedicine.pruLife.research} |
    When I click on Continue button on Chinese Medicine screen


  Scenario Outline: Verify the carousel on Chinese Medicine journey
    Then User verify following texts are displayed in Chinese Medicine screen
      | <Text>    |
      | <Button> |
    When I swipe to Right for chinese medicine on carousal "<PartialText>"
    Examples:
      | Text                          | PartialText                             | Button                                |
      | ${chineseMedicine.page1.text} | ${chineseMedicine.page1.partialText}    | ${chineseMedicine.skipButton}                   |
      | ${chineseMedicine.page2.text} | ${chineseMedicine.page2.partialText}    | ${chineseMedicine.skipButton}                   |
      | ${chineseMedicine.page3.text} | ${chineseMedicine.page3.partialText}    | ${chineseMedicine.startAssessmentBtn} |


  Scenario: User should be able to complete Chinese Medicine profile
    When I click on Start Assessment button on Chinese Medicine screen
    And I wait for 5 sec
    Then User verify following texts are displayed in Chinese Medicine screen
      | ${chineseMedicine.profile.title}           |
      | ${chineseMedicine.profile.description}     |
      | ${chineseMedicine.profile.mandatoryFields} |
    Then change Chinese Medicine user profile details
      | City            | ${chineseMedicine.profile.cityValue}        |
      | Smoking Habits  | ${chineseMedicine.profile.smokingHabitsValue}  |
      | Drinking Habits | ${chineseMedicine.profile.drinkingHabitsValue} |
      | Exercise Habits | ${chineseMedicine.profile.exerciseHabitsValue} |
    When I click on Next button on Chinese Medicine Profile screen
    When User verify following texts are displayed in Chinese Medicine screen
      | ${chineseMedicine.answer.option1} |
      | ${chineseMedicine.answer.option2} |
      | ${chineseMedicine.answer.option3} |
      | ${chineseMedicine.answer.option4} |
      | ${chineseMedicine.answer.option5} |
#      | ${chinese.medicine.NextButton}    |
#      | ${chinese.medicine.PreviousButton}|
      | ${chineseMedicine.statement.1}    |


  Scenario Outline: Verify the Q&A on Chinese Medicine journey
    And user selects "<Answer>" for the question "<Question>"
    Examples:
      | Question                                                     | Answer                       | QuestionStatements|
      | ${chineseMedicine.question.1}                                | ${chineseMedicine.answer.1}  | ${chineseMedicine.statement.1}|
      | ${chineseMedicine.question.2}                                | ${chineseMedicine.answer.2}  |                             |
      | ${chineseMedicine.question.3}                                | ${chineseMedicine.answer.3}  |                             |
      | ${chineseMedicine.question.4}                                | ${chineseMedicine.answer.4}  |                             |
      | ${chineseMedicine.question.5}                                | ${chineseMedicine.answer.5}  |                             |
      | ${chineseMedicine.question.6}                                | ${chineseMedicine.answer.6}  |                             |
      | ${chineseMedicine.question.7}                                | ${chineseMedicine.answer.7}  |                             |
      | ${chineseMedicine.question.8}                                | ${chineseMedicine.answer.8}  |                             |
      | ${chineseMedicine.question.9}                                | ${chineseMedicine.answer.9}  |                             |
      | ${chineseMedicine.question.10}                               | ${chineseMedicine.answer.10} |                             |
      | ${chineseMedicine.question.11}                               | ${chineseMedicine.answer.11} |                             |
      | ${chineseMedicine.question.12}                               | ${chineseMedicine.answer.12} |                             |
      | ${chineseMedicine.question.13}                               | ${chineseMedicine.answer.13} |                             |
      | ${chineseMedicine.question.14}                               | ${chineseMedicine.answer.14} |                             |
      | ${chineseMedicine.question.15}                               | ${chineseMedicine.answer.15} |                             |
      | ${chineseMedicine.question.16}                               | ${chineseMedicine.answer.16} |                             |
      | ${chineseMedicine.question.17}                               | ${chineseMedicine.answer.17} |                             |
      | ${chineseMedicine.question.18}                               | ${chineseMedicine.answer.18} |                             |
      | ${chineseMedicine.question.19}                               | ${chineseMedicine.answer.19} |                             |
      | ${chineseMedicine.question.20}                               | ${chineseMedicine.answer.20} |                             |
      | ${chineseMedicine.question.21}                               | ${chineseMedicine.answer.21} |                             |
      | ${chineseMedicine.question.22}                               | ${chineseMedicine.answer.22} |                             |
      | ${chineseMedicine.question.23}                               | ${chineseMedicine.answer.23} |                             |
      | ${chineseMedicine.question.24}                               | ${chineseMedicine.answer.24} |                             |
      | ${chineseMedicine.question.25}                               | ${chineseMedicine.answer.25} |                             |
      | ${chineseMedicine.question.26}                               | ${chineseMedicine.answer.26} |                             |
      | ${chineseMedicine.question.27}                               | ${chineseMedicine.answer.27} |                             |
      | ${chineseMedicine.question.28}                               | ${chineseMedicine.answer.28} |                             |
      | ${chineseMedicine.question.29}                               | ${chineseMedicine.answer.29} |                             |
      | ${chineseMedicine.question.30}                               | ${chineseMedicine.answer.30} |                             |
      | ${chineseMedicine.question.31}                               | ${chineseMedicine.answer.31} |                             |
      | ${chineseMedicine.question.32}                               | ${chineseMedicine.answer.32} |                             |
      | ${chineseMedicine.question.33}                               | ${chineseMedicine.answer.33} |                             |
      | ${chineseMedicine.question.34}                               | ${chineseMedicine.answer.34} |                             |
      | ${chineseMedicine.question.35}                               | ${chineseMedicine.answer.35} |                             |
      | ${chineseMedicine.question.36}                               | ${chineseMedicine.answer.36} |                             |
      | ${chineseMedicine.question.37}                               | ${chineseMedicine.answer.37} |                             |
      | ${chineseMedicine.question.38}                               | ${chineseMedicine.answer.38} |                             |
      | ${chineseMedicine.question.39}                               | ${chineseMedicine.answer.39} |                             |
      | ${chineseMedicine.question.40}                               | ${chineseMedicine.answer.40} |                             |
      | ${chineseMedicine.question.41}                               | ${chineseMedicine.answer.41} |                             |
      | ${chineseMedicine.question.42}                               | ${chineseMedicine.answer.42} |                             |
      | ${chineseMedicine.question.43}                               | ${chineseMedicine.answer.43} |                             |
      | ${chineseMedicine.question.44}                               | ${chineseMedicine.answer.44} |                             |
      | ${chineseMedicine.question.45}                               | ${chineseMedicine.answer.45} |                             |
      | ${chineseMedicine.question.46}                               | ${chineseMedicine.answer.46} |                             |
      | ${chineseMedicine.question.47}                               | ${chineseMedicine.answer.47} |                             |
      | ${chineseMedicine.question.48}                               | ${chineseMedicine.answer.48} |                             |
      | ${chineseMedicine.question.49}                               | ${chineseMedicine.answer.49} |                             |
      | ${chineseMedicine.question.50}                               | ${chineseMedicine.answer.50} |                             |
      | ${chineseMedicine.question.51}                               | ${chineseMedicine.answer.51} |                             |
      | ${chineseMedicine.question.52}                               | ${chineseMedicine.answer.52} |                             |
      | ${chineseMedicine.question.53}                               | ${chineseMedicine.answer.53} |                             |
      | ${chineseMedicine.question.54}                               | ${chineseMedicine.answer.54} |                             |
      | ${chineseMedicine.question.55}                               | ${chineseMedicine.answer.55} |                             |
      | ${chineseMedicine.question.56}                               | ${chineseMedicine.answer.56} |                             |
      | ${chineseMedicine.question.57}                               | ${chineseMedicine.answer.57} |                             |
      | ${chineseMedicine.question.58}                               | ${chineseMedicine.answer.58} |                             |
      | ${chineseMedicine.question.59}                               | ${chineseMedicine.answer.59} |                             |
      | ${chineseMedicine.question.60}                               | ${chineseMedicine.answer.60} |                             |
      | ${chineseMedicine.question.61}                               | ${chineseMedicine.answer.61} |                             |
      | ${chineseMedicine.question.62}                               | ${chineseMedicine.answer.62} |                             |
      | ${chineseMedicine.question.63}                               | ${chineseMedicine.answer.63} |                             |


    Scenario: Verify the Assessment completion screen
      Then User verify following texts are displayed in Chinese Medicine screen
        |${chineseMedicine.viewAssessment.header}|
        |${chineseMedicine.viewAssessment.subTitle}|
        |${chineseMedicine.viewAssessment.description1}|
        |${chineseMedicine.viewAssessment.description2}|


  Scenario: Verify the user can view the Assessment Record
    When user clicks on View Results button on Chinese Medicine Assessment screen
    Then User verify following texts are displayed in Chinese Medicine screen
        |${chineseMedicine.assessment.header}|
        |${chineseMedicine.assessment.subHeader}|
        |${chineseMedicine.assessment.status}|
        |${chineseMedicine.assessment.subStatus}|
        |${chineseMedicine.assessment.status1}|
        |${chineseMedicine.assessment.status2}|
        |${chineseMedicine.assessment.status3}|
        |${chineseMedicine.assessment.constitution.advice}|


  Scenario: Verify the Assessment Summary
    Then User verify following texts are displayed in Chinese Medicine screen
      | ${chineseMedicine.assessment.summary.title}|
      | ${chineseMedicine.assessment.summary.description}|
     When user clicks on View More button on Assessment Record screen


  Scenario Outline: Verify the "<Title>" Details of the Assessment
    Then User verify Assessment Details for the "<Condition>" and "<Description>"
    Examples:
      |Title| Condition                                                       | Description                                                     |
      |Constitution| ${chineseMedicine.assessment.details.constitution}       | ${chineseMedicine.assessment.details.constitutionDescription}   |
      |Change In Tongue| ${chineseMedicine.assessment.details.changeInTongue} | ${chineseMedicine.assessment.details.changeInTongueDescription} |
#      |Symptoms | ${chineseMedicine.assessment.details.symptoms}              | ${chineseMedicine.assessment.details.symptomsDescription}       |


#This scenario was not picked during execution
#  Scenario: Verify the Treatment Details of the Assessment
#    When user clicks on Treatments button on Assessment Details screen
#    Then User verifies Assessment Details for the Treatments
#      |${chineseMedicine.assessment.details.treatments.spirit}|
#      |${chineseMedicine.assessment.details.treatments.SpiritDescription}|
#      |${chineseMedicine.assessment.details.treatments.diet}|
#      |${chineseMedicine.assessment.details.treatments.dietDescription}|
#      |${chineseMedicine.assessment.details.treatments.exercise}|
#      |${chineseMedicine.assessment.details.treatments.exerciseDescription}|
#      |${chineseMedicine.assessment.details.treatments.acupoint}|
#      |${chineseMedicine.assessment.details.treatments.acupointDescription}|
#      |${chineseMedicine.assessment.details.treatments.baihui}|
#      |${chineseMedicine.assessment.details.treatments.hegu}|
#      |${chineseMedicine.assessment.details.treatments.quchi}|
#      |${chineseMedicine.assessment.details.treatments.zusanli}|
#      |${chineseMedicine.assessment.details.treatments.shenshu}|
#      |${chineseMedicine.assessment.details.treatments.livingStyle}|
#      |${chineseMedicine.assessment.details.treatments.livingStyleDescription}|