@babylon_health_assessment @babylon @pulse_sg @prodtest @OnepulseRegression
Feature: Verify the BabyLon All Health Assessment workflow are working as expected

  Scenario: User should be able to access and perform Babylon Health Assessment from Pulse app

    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    Given User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    When user enters registration details
      | FirstName   | testAutomation |
      | LastName    | testAutomation |
      | Email       | ${PULSE_EMAIL} |
      | Password    | Pas$1234       |
    And taps on continue "Sign_Up" button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I click skip button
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
    When I handle questions and answer
      | Hi, welcome to Healthcheck! It's nice to meet you.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | Nice to meet you too      |
      | Healthcheck is based on evidence and guidelines for adults, and is therefore only suitable for users aged 18 years or older and is not applicable to pregnant women. Please note that only certain risk factors and data from population averages are used in calculating risks, nutrition and activity guidance. Therefore, users with long-term medical conditions or disabilities may have different needs and risks than shown. Risks are calculated based on the assumption that all lifestyle and risk factors will remain the same for the foreseeable future. Results are for information purposes only are not intended to be used for any medical purpose (such as the detection, diagnosis, monitoring, management or treatment of any medical condition or disease). Information provided here should not be treated as medical advice or replace any advice given by a doctor, if you are concerned about any of the information you receive, please seek medical assistance. | OK, got it                |
      | You’ve chosen nutrition, so we’ll start by looking at your eating and drinking habits, and relevant medical history.                                                                                                                                                                                                                                                                                                                                                                                                                                          | Great                     |
      | I’ll be your partner for this process. Before we start I have a quick confession... I'm a chatbot.                                                                                                                                                                                                                                                                                                                                                                                                                                                            | What’s a chatbot?         |
      | A chatbot is an intelligent computer program that understands and responds appropriately to what you say … just like talking to a friend on an instant messenger.                                                                                                                                                                                                                                                                                                                                                                                             | OK, got it                |
      | Ready to build your profile?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | Sure, let's go!           |
      | Great! Let’s start by thinking about why nutrition is important to you. What's the main reason you chose it?                                                                                                                                                                                                                                                                                                                                                                                                                                                  | I want to lose weight     |
      | What was your sex at birth?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | Male                      |
      | How old are you? Here you can simply type in the box...                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       | 35##EditField             |
      | Firstly, how tall are you? You can type your answer like this: 178 cm or 5ft 10                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | 152 cm##EditField         |
      | And how much do you weigh? You can type your answer like this: 75kg. Again, please don’t forget the units: kg                                                                                                                                                                                                                                                                                                                                                                                                                                                 | 62 kg##EditField          |
      | What is your ethnic background?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | Indian                    |
      | Your work can affect your health, so I need to know what your current employment status is...                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | Employed                  |
      | OK, and have you ever done a long-term job involving a lot of manual work?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | No                        |
      | So I can give more specific advice, I'd like to ask for your postal code...                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | Skip for now              |
      | Now let's think about smoking. Please select the option that best applies to you:                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | I have never smoked       |
      | Do you regularly spend time with people who are smoking?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | No                        |
      | Thinking about your vaccinations now... have you had all 3 injections of the Hepatitis B vaccination?                                                                                                                                                                                                                                                                                                                                                                                                                                                         | No                        |
      | OK, here comes hydration... how many cups of water (or other non-caffeinated, sugar-free drinks) do you drink a day?                                                                                                                                                                                                                                                                                                                                                                                                                                          | 2                         |
      | Now, if you can’t do without your coffee first thing, I understand! However, caffeine is in a surprising number of drinks...                                                                                                                                                                                                                                                                                                                                                                                                                                  | OK, I knew that           |
      | How many cups of caffeinated drinks do you normally have a day?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | I don't drink caffeine    |
      | Now it’s time for sleep... not literally, but I'm now going to ask questions about your sleep pattern as it can play an important part in your health.                                                                                                                                                                                                                                                                                                                                                                                                        | It’s OK, I’m still awake  |
      | Great, let’s start with how much sleep you’re getting. In the last month, how much sleep did you normally get each night?                                                                                                                                                                                                                                                                                                                                                                                                                                     | 7 to 9 hours              |
      | Do you ever experience the following?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         | None of the above##Submit |
      | In the last month, how would you rate the quality of your sleep?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              | Very good                 |
      | Do you snore?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | No                        |
      | How many units do you think you drink each week?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              | 1##EditField              |
      | Let's think about fruit & veg now... how many portions the size of an orange (juice and smoothies both count) do you normally eat a day?                                                                                                                                                                                                                                                                                                                                                                                                                      | 2                         |
      | Now, if one portion is the size of your fist, how many portions of red or processed meat do you normally eat in a week?                                                                                                                                                                                                                                                                                                                                                                                                                                       | 2                         |
      | OK, keeping in mind that one portion is the size of your fist, how many portions of lean protein (like fish, chicken or beans) do you normally eat a week?                                                                                                                                                                                                                                                                                                                                                                                                    | 0                         |
      | Do you usually add salt to your food?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         | Yes                       |
      | How many times a week do you normally eat food that's high in saturated fat?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | Once or twice a week      |
      | So, how often do you choose whole grains over refined grains?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | Always                    |
      | Have either your mother, father or any siblings ever had stomach cancer?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | No                        |
      | OK, have you ever been diagnosed with diabetes?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | None of these             |
      | Have any of your parents or siblings been diagnosed with Type 2 diabetes?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     | No                        |
      | Now we've finished this section, what would you like to do?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | See my results            |

#    Then I click on "OK, got it" answer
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
   # And user click on "CONTINUE WITH EMAIL" with Email button
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}    |
     # | Password | Pas$1234  |
      | Password | Pulse@123  |
    Then I wait for 45 sec
    Given I create connection for api service
    And I set endpoint url for reading email as "https://mailsac.com/api/addresses/${PULSE_EMAIL}/messages/"
    And I send request to "get" the otp with "https://mailsac.com/api/raw/${PULSE_EMAIL}/" stored into variable "EMAIL_OTP"
    And I enter "${EMAIL_OTP}" OTP
    Then I wait for 10 sec
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I click on "Activity" link on digital twin screen
   # Then I start the assessment
    Then I start retaking the assessment
    And verify user is landed to activity assessment screen
    When I handle questions and answer
    #  | Activity helps maintain a healthy weight, heart and outlook by releasing endorphins. Here, I’ll ask you about the activity you do and measure it against current guidelines. | OK, let's go                       |
    #  | So I can update your disease risks, I might ask some questions you’ve seen before. Any new answers you give will replace your old ones.                                      | Got it                             |
    #  | Exercise-wise, I can’t exercise, so I understand if you find it difficult too. Here I’ll use official guidelines to see how you're doing...                                  | Got it                             |
      | How much time each week do you do moderate exercise like walking, casual cycling or cleaning?                                                                               | Less than 50 minutes                  |
      |  Intense exercise is when you exercise and find it hard to say more than a few words. Usually this includes running, swimming or fast cycling.                              | I don't do intense exercise        |
    #  | Do you do any regular sports training or competitions?                                                                                                                       | No                                 |
      | How many days a week do you do resistance activities like lifting weights, yoga or using exercise bands?                                                                     | I don't do any resistance exercise |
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
    When I navigate to login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}    |
      #| Password | Pas$1234  |
      | Password | Pulse@123  |
    Then I wait for 45 sec
    Given I create connection for api service
    And I set endpoint url for reading email as "https://mailsac.com/api/addresses/${PULSE_EMAIL}/messages/"
    And I send request to "get" the otp with "https://mailsac.com/api/raw/${PULSE_EMAIL}/" stored into variable "EMAIL_OTP"
    And I enter "${EMAIL_OTP}" OTP
    Then I wait for 10 sec
    And I navigate to Babylon health Assessment and Accept TermsAndCondition
    And I click on "Mood" link on digital twin screen
    Then verify user lands on Mood start assessment screen
  #  Then I start the assessment
    Then I start retaking the assessment

  #  Then user clicks on 'ok' button on health assessment screen

    When I handle questions and answer
      | You’ve chosen mood, so we’ll start by looking at your current mood, stress levels and things that can affect good mental health. | Great |
      | Firstly, how tall are you? You can type your answer like this: 178 cm or 5ft 10                                                         | 152 cm##EditField         |
      | And how much do you weigh? You can type your answer like this: 75kg. Again, please don’t forget the units: kg                           | 62 kg##EditField          |
      | Your work can affect your health, so I need to know what your current employment status is...                                           | Employed                  |
      | Have you ever had a injury causing a skull fracture, concussion or bleed on the brain?                                                                                    | No                             |
      | Has your mother, father or any of your siblings ever been diagnosed with any mental health problems?                                                                      | No                             |
      | This next set of questions are about your mood and mental well-being. Remember, anything you tell me is private                                                           | Let's go for it                |
      | Have you ever been diagnosed with any mental health problems?                                                                                                             | No                             |
      | Do you currently suffer from depression?                                                                                                                                  | No                             |
      | Little interest or pleasure in doing things                                                                                                                               | Nearly every day               |
      | Feeling down, depressed or hopeless                                                                                                                                       | Nearly every day               |
      | Feeling nervous, anxious or on edge                                                                                                                                       | Nearly every day               |
      | Not being able to stop or control worrying                                                                                                                                | Nearly every day               |
      | Worrying too much about different things                                                                                                                                  | Nearly every day               |
      | Trouble relaxing                                                                                                                                                          | Nearly every day               |
      | Being so restless that it is hard to sit still                                                                                                                            | Several days                   |
      | Becoming easily annoyed or irritable                                                                                                                                      | Several days                   |
      | Feeling afraid as if something awful might happen                                                                                                                         | Several days                   |
      | OK, next is the Rosenberg Self-Esteem Scale. All you need to do is rate how strongly you agree or disagree with 10 statements:                                            | Thanks, but let's skip for now |
     # | Do any of these currently apply to you?                                                                                                                                   | None of the above              |
      # | Are you currently being treated for, or suffering from, depression?                                                                                                       | No                             |
      #| The pain and stress of losing a loved one can have a big impact on your health, so I'm sorry to have to ask, but have you lost someone important to you in the last year? | No                             |
      | In the last month, how often have you felt that you were unable to control the important things in your life?                                                             | Very often                     |
      | In the last month, how often have you felt confident about your ability to handle your personal problems?                                                                 | Almost never                   |
      | In the last month, how often have you felt that things were going your way?                                                                                               | Almost never                   |
      | In the last month, how often have you felt difficulties were piling up so high that you could not overcome them?                                                          | Very often                     |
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