@babylon_health_assessment_lnrefactor
Feature: Verify the BabyLon All Health Assessment workflow are working as expected

  Scenario: New user registration in OnePulse app

    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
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
#    And I click the continue button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    Then I click skip buttons
    And user should be landed to "Home" screen

  Scenario: User should be able to access and perform Babylon Health Assessment from Pulse app
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    Then I enter babylon registration details
      | FirstName | Pulse      |
      | LastName  | QA         |
      | Gender    | Male       |
      | DOB       | 13-11-1984 |
    And I confirm the registration
    And I click on Babylon Health Assessment Get Started button
    Then I verify following options are present for assessment
      | Full Assessment |
      | Nutrition       |
      | Activity        |
      | Mood            |
    When I click on "Nutrition" option for health assessment
    When I handle Babylon "HealthAssessment_Nutriton" questions and answers
    And I click on "View Digital Twin" answer
    And I close the Digital Twin screen
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I click on "Nutrition" link on digital twin screen
    Then I verify "Nutrition" screen is displayed
    Then I verify following Health Results are displayed
      | Red meat Good              |
      | Protein Alert              |
      | Caffeine Good              |
      | Fruit and vegetables Alert |
      | BMI 26.8                   |
      | Whole grains Good          |
      | Fat Good                   |
      | Hydration Caution          |
      | Alcohol Good               |
    And I close the health Assessment screen
    Then I sign out from pulse app

  @OnePulseRegression @pulseRegression
  Scenario: User should be able to access Babylon Health Assessment from Pulse app and perform 'activity' workflow
    Given User has pulse app
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 5 sec
    And I click the Sign in link
    And I select the language option on toggle bar as required on login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}   |
      | Password | {pulse.password} |
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 2 sec
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I click on "Activity" link on digital twin screen
   # Then I start the assessment
    Then I start retaking the assessment
    And verify user is landed to activity assessment screen
    When I handle questions and answer
    #  | Activity helps maintain a healthy weight, heart and outlook by releasing endorphins. Here, I’ll ask you about the activity you do and measure it against current guidelines. | OK, let's go                       |
    #  | So I can update your disease risks, I might ask some questions you’ve seen before. Any new answers you give will replace your old ones.                                      | Got it                             |
    #  | Exercise-wise, I can’t exercise, so I understand if you find it difficult too. Here I’ll use official guidelines to see how you're doing...                                  | Got it                             |
      | How much time each week do you do moderate exercise like walking, casual cycling or cleaning?                                                 | Less than 50 minutes               |
      | Intense exercise is when you exercise and find it hard to say more than a few words. Usually this includes running, swimming or fast cycling. | I don't do intense exercise        |
    #  | Do you do any regular sports training or competitions?                                                                                                                       | No                                 |
      | How many days a week do you do resistance activities like lifting weights, yoga or using exercise bands?                                      | I don't do any resistance exercise |
    Then user should be prompted to view result
      | text | That's the end of the questions, let's see your results... |
   # And click on view result button
    And I click on "View Digital Twin" answer
    And I click on "Activity" link on digital twin screen
    Then I verify following Health Results are displayed
      | Strength Alert |
      | Cardio Caution |
    And I close the health Assessment screen
    Then I sign out from pulse app

  @OnePulseRegression @pulseRegression
  Scenario: User should be able to access Babylon Health Assessment from Pulse app and perform 'mood' workflow
    Given User has pulse app
  #  And user click on "CONTINUE WITH EMAIL" with Email button
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 5 sec
    And I click the Sign in link
    And I select the language option on toggle bar as required on login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 2 sec
    Then I wait for 10 sec
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I click on "Mood" link on digital twin screen
    Then verify user lands on Mood start assessment screen
  #  Then I start the assessment
    Then I start retaking the assessment

  #  Then user clicks on 'ok' button on health assessment screen

    When I handle questions and answer
      | You’ve chosen mood, so we’ll start by looking at your current mood, stress levels and things that can affect good mental health. | Great                          |
      | Firstly, how tall are you? You can type your answer like this: 178 cm or 5ft 10                                                  | 152 cm##EditField              |
      | And how much do you weigh? You can type your answer like this: 75kg. Again, please don’t forget the units: kg                    | 62 kg##EditField               |
      | Your work can affect your health, so I need to know what your current employment status is...                                    | Employed                       |
      | Have you ever had a injury causing a skull fracture, concussion or bleed on the brain?                                           | No                             |
      | Has your mother, father or any of your siblings ever been diagnosed with any mental health problems?                             | No                             |
      | This next set of questions are about your mood and mental well-being. Remember, anything you tell me is private                  | Let's go for it                |
      | Have you ever been diagnosed with any mental health problems?                                                                    | No                             |
      | Do you currently suffer from depression?                                                                                         | No                             |
      | Little interest or pleasure in doing things                                                                                      | Nearly every day               |
      | Feeling down, depressed or hopeless                                                                                              | Nearly every day               |
      | Feeling nervous, anxious or on edge                                                                                              | Nearly every day               |
      | Not being able to stop or control worrying                                                                                       | Nearly every day               |
      | Worrying too much about different things                                                                                         | Nearly every day               |
      | Trouble relaxing                                                                                                                 | Nearly every day               |
      | Being so restless that it is hard to sit still                                                                                   | Several days                   |
      | Becoming easily annoyed or irritable                                                                                             | Several days                   |
      | Feeling afraid as if something awful might happen                                                                                | Several days                   |
      | OK, next is the Rosenberg Self-Esteem Scale. All you need to do is rate how strongly you agree or disagree with 10 statements:   | Thanks, but let's skip for now |
     # | Do any of these currently apply to you?                                                                                                                                   | None of the above              |
      # | Are you currently being treated for, or suffering from, depression?                                                                                                       | No                             |
      #| The pain and stress of losing a loved one can have a big impact on your health, so I'm sorry to have to ask, but have you lost someone important to you in the last year? | No                             |
      | In the last month, how often have you felt that you were unable to control the important things in your life?                    | Very often                     |
      | In the last month, how often have you felt confident about your ability to handle your personal problems?                        | Almost never                   |
      | In the last month, how often have you felt that things were going your way?                                                      | Almost never                   |
      | In the last month, how often have you felt difficulties were piling up so high that you could not overcome them?                 | Very often                     |
    Then user should be prompted to view result
      | text | That's the end of the questions, let's see your results... |

  #  Then I click on 'View results' button after assessment
    And I click on "View Digital Twin" answer
    And I click on "Mood" link on digital twin screen
    Then I verify following conditions are displayed
      | Mood          |
      | Self esteem   |
      | Stress        |
      | Anxiety       |
      | Disease Risk  |
      | MAKE A CHANGE |