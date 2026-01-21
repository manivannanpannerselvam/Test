#@babylonRibFacture  @OnepulseRegression @pulseRegression @OPUATRegressionSG
Feature: Verify the BabyLon Rib Fracture workflow is working as expected and user can the chat history after consultation
  Following condition should meet to run this script:
  Age:39
  Sex:Male
  Country:Singapore

  Scenario: User should be able to access Babylon from Pulse app and perform Rib Fracture workflow
    Given User has pulse app
    And I assign "${Babylon.rib}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password |${Password.text} |
    And User clicks on signin button
   # Then I wait for 59 sec
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
  #  Then I wait for 6 sec
#    Then I click skip button
#    And I navigate to Babylon Page and Accept TermsAndCondition
    And I navigate to Babylon Symptoms Page
#    Then change personal details
#    Then I enter babylon registration details
#      | FirstName | Pulse |
#      | LastName  | QA    |
#      | Gender    | Male  |
#      | DOB         | 3-August-1972    |
#    And I confirm the registration
   # Then I wait for 6 sec
    Then I enter "Chest Pain" symptoms on Babylon screen And select "Pain in the chest."
    Then I click on Ok button after noting the caseid:
      | text | Thanks for taking part in user testing. Please record the following case id |
    Then verify user is landed to Rib Fracture consultation screen
    When I handle questions and answer
      | Where in your chest is the pain?                                | Right##Submit         |
      | How would you describe your chest pain?                         | Dull or aching        |
      | Is your chest pain close to the worst pain you can imagine?     | No                    |
      | Did your chest pain start very suddenly or gradually?           | Gradually         |
      | Does the pain in your chest go anywhere else?                   | No##Submit            |
      | Do any of these make your chest pain better or worse?           | Moving around makes it worse##Submit |
#      | Is there any other related symptom you’d like to tell me about? | No                    |

    Then I handle questions and answer
      | How long have you had all of your symptoms for?                             | For days                  |
      | Have you been diagnosed with diabetes?                                      | No                        |
      | Are you diagnosed with high cholesterol?                                    | No                        |
      | Do you currently have a diagnosis of the following blood pressure problems? | No                        |
      | Do you smoke cigarettes?                                                    | I've never smoked         |
      | Do you have a body mass index (BMI) over 30 or has a medical professional told you that you're obese? | No |
      | Do any of the following apply to you?                                       | None of the above##Submit |
      | Have you experienced any difficulty breathing?                              | None of the above##Submit |
      | Do you have a cough?                                                        | No                        |
      | Is your ribcage or chest painful when you press or touch it?                | Yes                       |
      | Have you injured your chest recently?                                       | Yes                       |
#      | Have you been having heart palpitations?                                    | No                        |
#      | Have you had a fit or fainted in the last month?                            | None of the above##Submit |
#      | Do you have pain in your back?                                              | No                        |
#      | Have you lifted any heavy objects recently?                                 | No                        |
#      | Have you been diagnosed with rheumatoid arthritis?                          | No                        |
#      | Does your chest feel tight when breathing?                                  | No                        |
#      | Have you previously been diagnosed with an anxiety disorder?                | No                        |
#      | Have you ever had a panic attack?                                           | No                        |
    Then I verify the closure summary and click on continue button
      | text | Great, we're all done. Please remember, this service is only for general information purposes and isn't a personal or medical diagnosis. If your symptoms persist, change or worsen, or you are concerned seek further advice. |

    Then I click on view results to see the possible causes
    And Verify following 3 possible causes are displayed
    When I click on "Chest strain" cause
    Then I verify following conditions are displayed
      | Chest wall muscle strain                                              |
      | This can usually be treated at home.                                  |
      | Why this condition could be the potential cause?                      |
      | Some of your answers indicate that this condition could be the cause: |
      | Injury of chest wall                                                  |
      | Pain in chest made worse with movement of ribs                                     |
      | Right sided chest pain                                                |
      | Dull chest pain                                                       |
      | Painful to press on chest                                             |

    And I click on back button to move back to possible causes screen
  #  When I click on "Broken Rib" cause
    When I click on "Costochondritis" cause
    Then I verify following conditions are displayed
      | Costochondritis                                       |
      | This can usually be treated at home.                 |
      | Why this condition could be the potential cause? |
      | Injury of chest wall                             |
      | Pain in chest made worse with movement of ribs   |
      | Right sided chest pain                           |
      | Dull chest pain                                  |
      | Painful to press on chest                        |

#    And I click on back button to move back to possible causes screen
#    When I click on "Costochondritis" cause
#    Then I verify following conditions are displayed
#      | Costochondritis                                  |
#      | This can usually be treated at home.             |
#      | Why this condition could be the potential cause? |
#      | Injury of chest wall                             |
#      | Chest pain that started suddenly                 |
#      | Right sided chest pain                           |
#      | Dull chest pain                                  |
#      | Painful to press on chest                        |
    And I click on back button to move back to home
    Then I sign out from pulse app




