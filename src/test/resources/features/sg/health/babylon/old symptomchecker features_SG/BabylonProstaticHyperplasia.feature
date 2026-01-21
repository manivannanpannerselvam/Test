#@babylon_prostatic_hyperplasia @OnePulseRegression @pulseRegression @OPUATRegressionSG

Feature: Verify the BabyLon Prostatic HyperPlasia workflow is working as expected
  Following condition should meet to run this script:
  Age:58
  Sex:Male
  Country:Singapore


  Scenario: User should be able to access Babylon from Pulse app and perform Prostatic Hyperplasia workflow
   Given I assign "${pulse.babylon.prostatic.username}" to variable "PULSE_EMAIL"
   And I assign "${parity.password}" to variable "USER_PASSWORD"
   # Given I generate random number and assign to variable "RANDOM_NUMBER"
   # And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
   # And I calculate age of the user is 58 in "dd-MM-yyyy" format from current date and assign to variable "DOB"
    Given User has pulse app
   # And user click on "CONTINUE WITH EMAIL" with Email button
   # When user enters registration details
    #  | FirstName   | testAutomation |
    #  | LastName    | testAutomation |
    #  | Email       | ${PULSE_EMAIL} |
    #  | Password    | Pas$1234       |
   # And taps on continue "Sign_Up" button
    When I navigate to login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}     |
      | Password | ${USER_PASSWORD}           |
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
  #  Then I wait for 6 sec
  #  Then I click skip button
    And I navigate to Babylon Page and Accept TermsAndCondition
   # Then I enter babylon registration details
     # | FirstName | Pulse |
     # | LastName  | QA    |
     # | Gender    | Male  |
     # | DOB       | {DOB} |
   # And I confirm the registration
   # Then I wait for 2 sec
    Then I enter "Difficulty passing urine" symptoms on Babylon screen And select "Problems passing urine."
  #  When I handle questions and answer

    #  | Is there any other related symptom you’d like to tell me about? | No                                                               |
    Then I click on Ok button after noting the caseid:
      | text | Thanks for taking part in user testing. Please record the following case id |
    Then I handle questions and answer
      | Which problems are you having when urinating?                   | Flow isn't as strong as usual##Dribbling after urinating##Submit |
      | Does it hurt or sting when you urinate?                                                                         | No                                                                                                   |
      | When urinating, have you noticed any of the following?                                                          | Urinating more often than usual##Urgently needing to urinate##Difficulty starting to urinate##Submit |
      | Does your urine look different to usual?                                                                        | Yes                                                                                                  |
      | In what way does your urine look different?                                                                     | None of the above##Submit                                                                            |
      | Have you ever been diagnosed with 3 or more urinary tract infections in a single year?                          | No                                                                                                   |
      | Do any of these describe your poos (stools)?                                                                    | I don't know##Submit                                                                                 |
      | Do you have any pain in your abdomen?                                                                           | No                                                                                                   |
      | Do you feel sick or have you vomited?                                                                           | None of the above##Submit                                                                            |
      | Do you have or have you recently had a fever?                                                                   | No                                                                                                   |
      | How long have you had all of your symptoms for?                                                                 | For days                                                                                            |
     # | Are you feeling tired, unwell, lethargic or run down?                                                           | No                                                                                                   |
     # | Has your appetite changed recently?                                                                             | None of the above                                                                                    |
     # | Are you feeling confused or unable to remember things?                                                          | None of the above##Submit                                                                            |
     # | Have you ever been diagnosed with a spinal cord injury?                                                         | No                                                                                                   |
      | Have you noticed any of these issues when you pass stool?                                                       | None of the above##Submit                                                                            |
      | One symptom that can be concerning is bleeding from the anus. Have you experienced this?                        | No                                                                                                   |
      | Have you gained or lost weight recently without trying to?                                                      | Lost weight unexpectedly                                                                             |
      | Do you have pain in your back?                                                                                  | No                                                                                                   |
      | Have you noticed any abnormal muscle weakness lately?                                                           | None of the above##Submit                                                                            |
      | This might sound a bit strange but does your anus feel numb when wiping?                                        | No                                                                                                   |
      | Do you have bowel incontinence?                                                                                 | No                                                                                                   |
      | Have you been involved in a traffic accident recently?                                                          | No                                                                                                   |
      | Do you currently have any of these prostate conditions?                                                         | No##Submit                                                                                           |
      | Have you been shivering intensely or uncontrollably?                                                            | No                                                                                                   |
      | Have you had any of these problems with your penis?                                                             | None of the above##Submit                                                                            |
      | Do you have any pain in your testicles?                                                                         | No                                                                                                   |

    #  | This is a bit personal, but have you noticed any of these problems around your anus?                            | None of the above##Submit                                                                            |
    #  | For how long have you been experiencing all of your symptoms?                                                   | For months                                                                                           |
    #  | Do you have difficulty sleeping?                                                                                | No                                                                                                   |
    #  | Do you have any of the following problems?                                                                      | I don't know                                                                                         |
    #  | When you ejaculate, do you find it painful?                                                                     | I don't know                                                                                         |
    #  | Has your father, or any brothers, ever been diagnosed with prostate cancer?                                     | No                                                                                                   |
    #  | Have you noticed any of these changes in your testicles?                                                        | I don't know##Submit                                                                                 |
    #  | Do you have any of these problems with the skin around your genitals?                                           | I don't know##Submit                                                                                 |
    #  | Are you much thirstier than usual?                                                                              | No                                                                                                   |
    #  | Have you been diagnosed with diabetes?                                                                          | No                                                                                                   |
    #  | Have either of your parents, or any siblings, ever been diagnosed with type 1 diabetes?                         | No                                                                                                   |
    #  | Have either of your parents, or any siblings, ever been diagnosed with type 2 diabetes?                         | No                                                                                                   |
    #  | Have you noticed your skin or the whites of your eyes going yellow?                                             | No                                                                                                   |
    #  | Have you ever consumed more than 14 units of alcohol a week on a regular basis? 1 unit is equal to 1 small shot of spirit, 1 small glass of wine or 1/2 a pint of beer. | I don't know                                                                                         |

    Then I verify the closure summary and click on continue button
      | text | If your symptoms persist, change or worsen, or you are concerned seek further advice. |
    Then I click on view results to see the possible causes
    And Verify following possible causes are displayed
      | Something potentially serious   |
      | Benign Prostatic Hyperplasia |
    When I select on "Benign Prostatic Hyperplasia" cause with offset 100 in report
    Then I verify following conditions are displayed
      | Benign Prostatic Hyperplasia                                          |
      | This usually requires seeing a GP.                                    |
      | Why this condition could be the potential cause?                      |
      | Some of your answers indicate that this condition could be the cause: |
      | Difficulty starting urination                                         |
      | Increased frequency of urination                                      |
      | Urgent need to urinate                                                |
      | Decreased flow of urine                                               |
      | Dribbling of urine                                                    |

    And I click on back button to move back to possible causes screen
    When I select on "Something potentially serious" cause with offset 500 in report
    Then I verify following conditions are displayed
      | Something potentially serious                    |
      | This usually requires seeing a GP.               |
      | Why this condition could be the potential cause? |
      | Unintentional weight loss                        |
      | Difficulty starting urination                    |
      | Increased frequency of urination                 |
      | Urgent need to urinate                           |
      | Decreased flow of urine                          |
      | Dribbling of urine                               |

    And I click on back button to move back to home
    Then I sign out from pulse app

  Scenario: User should be able to view the chat history in Babylon system checker screen after consultation
    Given I assign "${pulse.babylon.prostatic.username}" to variable "PULSE_EMAIL"
    And I assign "${parity.password}" to variable "USER_PASSWORD"
    Given User has pulse app
    #And user click on "CONTINUE WITH EMAIL" with Email button
    #And I assign "pulse726090211217@mailsac.com" to variable "PULSE_EMAIL"
    When I navigate to login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}     |
      | Password | ${USER_PASSWORD}           |
    #Then I wait for 45 sec
   # Given I create connection for api service
   # And I set endpoint url for reading email as "https://mailsac.com/api/addresses/${PULSE_EMAIL}/messages/"
   # And I wait until OTP mail received
   #   | UserName | ${PULSE_EMAIL} |
   # And I send request to "get" the otp with "https://mailsac.com/api/raw/${PULSE_EMAIL}/" stored into variable "EMAIL_OTP"
   # And I enter "${EMAIL_OTP}" OTP
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    And I navigate to Babylon Page and Accept TermsAndCondition
    Then I click on view chat history
    And verify user is landed to Babylon Chat History Screen
    Then I wait for 5 sec
    Then I verify the chat history is "present"
    And I get the count of babylon chat history in variable "CHAT_HISTORY_COUNT"
    Then I open latest babylon chat history logs
    Then I wait for 2 sec
    ##PCAPULSE-1005 Defect coverage ,below step is failing due to open defect
    Then I verify the chat history should show full chat
    Then I close the babylon latest Chat History screen
    ##PCAPULSE-1015
    Then I verify a new chat history is not created
    And I move back to home screen from view chat history screen
    And I sign out from pulse app