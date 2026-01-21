#@babylonVirusRash  @OnepulseRegression @pulseRegression @OPUATRegressionSG
Feature: Verify the BabyLon Human Immune Virus workflow is working as expected
  Following condition should meet to run this script:
  Age:48
  Sex:Male
  Country:Singapore

  Scenario: User should be able to access Babylon from Pulse app and perform Human Immune Virus Rash workflow
    Given User has pulse app
    And I assign "${Babylon.virusrash}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}  |
      | Password | Pulse@123       |
    And User clicks on signin button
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
    Then I enter "Rash " symptoms on Babylon screen And select "Change in appearance of skin colour or texture"


#      | Is there any other related symptom you’d like to tell me about? | No  |
    Then I click on Ok button after noting the caseid:
      | text | Thanks for taking part in user testing. Please record the following case id |
    Then I handle questions and answer
      | Does your rash become lighter in colour when you press on it?                            | Yes |
      | Have you experienced any difficulty breathing?                                           | I don't know##Submit                                   |
      | Do you have any problems with your tongue?                                               | None of the above##Submit                              |
      | Does any part of your face look swollen?                                                 | I don't know                                           |
      | Do you have any of these problems with your eyelid(s)?                                   | I don't know##Submit                                   |
      | Do you have or have you recently had a fever?                                            | Yes                                                    |
      | Do you have a cough?                                                                     | Yes                                                    |
      | Is it a dry cough or are you bringing something up?                                      | Dry                                                    |
#      | What are you coughing up?                                                                | Clear or white phlegm                                  |
      | Have you been coughing a lot more at night?                                              | No                                                    |
      | Do you have a sore throat or any of these problems?                                      | Swollen tonsils##Submit               |
      | How long have you had all of your symptoms for?                                          | For months                                             |
      | Have you gained or lost weight recently without trying to?                               | Lost weight unexpectedly                               |
      | Does the slightest knock or bump cause you to bruise?                                    | No                                                     |
      | Do you have pain in your bones?                                                          | No                                                     |
      | Do you have a significantly weakened immune system due to an existing condition or from taking medication? | No                                   |
      | Is there an unusual lump or swelling in the front middle part of your neck?              | Yes                                                    |
      | Have either of your parents or any siblings been diagnosed with an overactive thyroid?   | Yes                                                    |
      | Have either of your parents, or any siblings, ever been diagnosed with thyroid cancer?   | Yes                                                    |
      | Do you have any pain in your abdomen?                                                    | No                                                     |
      | Do any of these describe your poos (stools)?                                             | They are loose or watery (diarrhoea), and I'm going more often than usual##Submit |
      | Have you had diarrhoea more than 6 times in one day?                                     | Yes                                                    |
      | Do you regularly have diarrhoea at night?                                                | No                                                    |
      | Have you noticed your skin or the whites of your eyes going yellow?                      | No                                                     |
#      | Are you feeling tired, unwell, lethargic or run down?                                    | Yes                                                    |
#      | Which of these describes how you feel?                                                   | Generally unwell, tired, lethargic or fatigued##Submit |
#      | Have you gained or lost weight recently without trying to?                               | Lost weight unexpectedly                               |
#      | Does the slightest knock or bump cause you to bruise?                                    | No                                                     |
#      | Is there an unusual lump or swelling in the front middle part of your neck?              | No                                                     |
#      | Have either of your parents or any siblings been diagnosed with an overactive thyroid?   | No                                                     |
#      | Have either of your parents, or any siblings, ever been diagnosed with thyroid cancer?   | No                                                     |
#      | Do you have any pain in your abdomen?                                                    | No                                                     |
#      | Have you noticed your skin or the whites of your eyes going yellow?                      | No                                                     |
#      | Do you have a headache?                                                                  | No                                                     |
#      | Do you have any problems moving your neck?                                               | None of the above##Submit                              |
#      | Have you had a fit or fainted in the last month?                                         | None of the above##Submit                              |
#      | Is normal room lighting or daylight hurting your eyes?                                   | No                                                     |
#      | Do you feel sick or have you vomited?                                                    | None of the above##Submit                              |
#      | Do you have a fever?                                                                     | Yes                                                    |
#      | Are you feeling confused or unable to remember things?                                   | None of the above##Submit                              |
#      | Have you been noticeably sweating more than usual?                                       | None of the above##Submit                              |
#      | For how long have you been experiencing all of your symptoms?                            | For months                                             |
#      | Have you ever been diagnosed with a sexually transmitted infection?                      | No                                                     |
#      | Are your lymph glands swollen?                                                           | No                                                     |
#      | Do you look paler than usual?                                                            | No                                                     |
#      | Have you ever had sex (vaginal or anal)?                                                 | No                                                     |
#      | Is your heart beating faster than usual?                                                 | No                                                     |
#      | Have you noticed anything unusual about your stools?                                     | My stools are very watery##Submit                      |
#      | Have you had diarrhoea more than 6 times in one day?                                     | No                                                     |
#      | Do you regularly have diarrhoea at night?                                                | No                                                     |
#      | Have you ever consumed more than 14 units of alcohol a week on a regular basis           | None of the above                                      |
#      | Do you have joint pain in several areas of your body?                                    | No                                                     |
#      | Have you noticed any change to your vision?                                              | No                                                     |
#      | Do you have any chest pain?                                                              | No                                                     |
#      | One symptom that can be concerning is bleeding from the anus. Have you experienced this? | No                                                     |
#      | Have you been diagnosed with either of these thyroid conditions?                         | No                                                     |

    Then I verify the closure summary and click on continue button
      | text | Great, we're all done. Please remember, this service is only for general information purposes and isn't a personal or medical diagnosis. If your symptoms persist, change or worsen, or you are concerned seek further advice. |

    Then I click on view results to see the possible causes
    And Verify following possible causes are displayed
      | Overactive thyroid            |
      | Thyrotoxic crisis             |
    When I select on "Overactive thyroid" cause with offset 100 in report
    Then I verify following conditions are displayed
      | Overactive thyroid                                                    |
      | This usually requires seeing a GP.                                    |
      | Why this condition could be the potential cause?                      |
      | Some of your answers indicate that this condition could be the cause: |
      | Family history of hyperthyroidism                                     |
      | Unintentional weight loss                                             |
      | Diarrhoea                                                             |
      | Severe diarrhoea                                                      |
      | Rash that becomes lighter when pressed                                |
      | Swelling in neck                                                      |

    And I click on back button to move back to possible causes screen
    When I select on "Thyrotoxic crisis" cause with offset 500 in report
    Then I verify following conditions are displayed
      | Thyrotoxic crisis                                    |
      | This is usually treated at the emergency department. |
      | Why this condition could be the potential cause?     |
      | Family history of hyperthyroidism                    |
      | Unintentional weight loss                            |
      | Diarrhoea                                            |
      | Severe diarrhoea                                     |
      | Rash that becomes lighter when pressed               |
      | Fever                                                |
      | Swelling in neck                                     |

    And I click on back button to move back to home
    Then I sign out from pulse app
