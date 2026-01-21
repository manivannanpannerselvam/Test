#@babylonHernia  @OnepulseRegression @pulseRegression @OPUATRegressionSG
Feature: Verify the BabyLon Groin Mass workflow is working as expected
  Following condition should meet to run this script:
  Age:55
  Sex:Male
  Country:Singapore

  Scenario: User should be able to access Babylon from Pulse app and perform Groin mass workflow
    Given User has pulse app
    And I assign "${Babylon.hernia}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}  |
      | Password | ${Password.text} |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 14 sec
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
    Then I wait for 6 sec
    Then I enter "Groin mass" symptoms on Babylon screen And select "A lump under the skin at the hip crease."
#      | Is there any other related symptom you’d like to tell me about? | No                                                             |
    Then I click on Ok button after noting the caseid:
      | text | Thanks for taking part in user testing. Please record the following case id |
    Then verify user is landed to inguinal hernia consultation screen
    When I handle questions and answer
      | What best describes the swelling in your groin?                 | It comes and goes depending on my position or if I press on it |
      | Have you injured your groin recently?                                                                 | No                        |
      | Do you have pain in your groin?                                                                       | No                        |
      | Do you have any pain in your abdomen?                                                                 | No                        |
      | Do you have any pain in your testicles?                                                               | No                        |
      | Have you noticed any of these changes in your testicles?                                              | None of the above##Submit |
      | Does it hurt or sting when you urinate?                                                               | No                        |
      | When urinating, have you noticed any of the following?                                                | None of the above##Submit |
      | Do you have or have you recently had a fever?                                                         | No                        |
      | Do you feel sick or have you vomited?                                                                 | None of the above##Submit |
      | How long have you had all of your symptoms for?                                                       | For months                |
      | Have you gained or lost weight recently without trying to?                                            | Lost weight unexpectedly  |
      | Have you ever had sex (vaginal or anal)?                                                              | No                        |
      | Do you have a cough?                                                                                  | No                        |
      | Do any of these describe your poos (stools)?                                                          | None of the above##Submit |
      | One symptom that can be concerning is bleeding from the anus. Have you experienced this?              | No                        |
      | Have you been diagnosed with either of these thyroid conditions?                                      | No                        |

#      | Do you have a body mass index (BMI) over 30 or has a medical professional told you that you're obese? | No                        |
#      | Have you lifted any heavy objects recently?                                                           | Yes                       |
#      | Have you recently come into contact with someone who has tuberculosis?                                | No                        |
#      | Have you felt a lump in your abdomen?                                                                 | No                        |
#      | Do you have pain in your back?                                                                        | No                        |
#      | Have you noticed any abnormal muscle weakness lately?                                                 | None of the above##Submit |
#      | Is your stomach bloated or swollen?                                                                   | None of the above##Submit |
#      | Has there been a significant change in your bowel habits, lasting for a few days or more?             | No                        |
#      | Have you noticed anything unusual about your stools?                                                  | None of the above##Submit |
#      | Have you noticed any of these issues when you pass stool?                                             | None of the above##Submit |
#      | This is a bit personal, but have you noticed any of these problems around your anus?                  | None of the above##Submit |
#      | For how long have you been experiencing all of your symptoms?                                         | For months                |
#      | Do you have a body mass index (BMI) over 30 or has a medical professional told you that you're obese? | No                        |
#
#      | Have you felt a lump in your abdomen?                                                                 | No                        |
#      | Do you currently have any of these prostate conditions?                                               | No##Submit                |
#      | Have you been diagnosed with a connective tissue disorder?                                            | No                        |
#      | Have you gained or lost weight recently without trying to?                                            | No                        |
#
#
#      | Are you having any problems passing urine or going more or less frequently than usual?                | No                        |
#      | Do you have bowel incontinence?                                                                       | No                        |
#      | This might sound a bit strange but does your anus feel numb when wiping?                              | No                        |

    Then I verify the closure summary and click on continue button
      | text | Great, we're all done. Please remember, this service is only for general information purposes and isn't a personal or medical diagnosis. If your symptoms persist, change or worsen, or you are concerned seek further advice. |

    Then I click on view results to see the possible causes
      #   And Verify following 2 possible causes are displayed
#    When I click on "inguinal hernia" cause
    When I click on "inguinal hernia" cause
    Then I verify following conditions are displayed
      | Uncomplicated inguinal hernia      |
      | This usually requires seeing a GP. |
#      | Lifting heavy objects              |
      | Reducible groin mass               |
      | Groin mass or lump                 |

    And I click on back button to move back to possible causes screen
    When I click on "femoral hernia" cause
    Then I verify following conditions are displayed
      | Uncomplicated femoral hernia       |
      | This usually requires seeing a GP. |
#      | Lifting heavy objects              |
      | Reducible groin mass               |
      | Groin mass or lump                 |

#    And I click on back button to move back to possible causes screen
#    When I click on "Something potentially serious" cause
#    Then I verify following conditions are displayed
#      | Uncomplicated femoral hernia       |
#      | This usually requires seeing a GP. |
#      | Unintentional weight loss          |
#      | Groin mass or lump                 |

    And I click on back button to move back to home
    Then I sign out from pulse app