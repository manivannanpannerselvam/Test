#@babylonAnalLump  @OnepulseRegression @pulseRegression @sanityTest @OPUATRegressionSG @ignore

Feature: Verify the BabyLon Perianal lump workflow is working as expected
  Following condition should meet to run this script:
  Age:48
  Sex:Male
  Country:Singapore

  Scenario: User should be able to access Babylon from Pulse app and perform Perianal lump workflow
    Given User has pulse app
    And I assign "${Babylon.AnalLump}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}   |
      | Password | ${Password.text} |
    And User clicks on signin button
 #   Then I wait for 59 sec
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"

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
    Then I enter "Anal Lump" symptoms on Babylon screen And select "Feeling a lump around the opening of the back passage"
#    When I handle questions and answer
#      | Is there any other related symptom you’d like to tell me about? | No |
    Then I click on Ok button after noting the caseid:
      | text | Thanks for taking part in user testing. Please record the following case id |
    Then I handle questions and answer
      | Other people with your symptoms sometimes experience pain around the buttocks or anus. Have you experienced this? | No                                       |
      | This is a bit personal, but have you noticed any of these problems around your anus?                              | Skin irritation##Submit                  |
      | One symptom that can be concerning is bleeding from the anus. Have you experienced this?                          | Yes                                      |
      | Where have you seen the blood?                                                                                    | Mixed in with my stools                  |
      | Have you noticed any of these issues when you pass stool?                                                         | I have to strain to pass a stool##Submit |
      | Do any of these describe your poos (stools)?                                                                      | None of the above##Submit                |
      | Have you gained or lost weight recently without trying to?                                                        | No                                       |
      | Have you ever had sex (vaginal or anal)?                                                                          | Yes                                      |
      | Have you had sex (vaginal or anal) in the past 6 months?                                                          | No                                       |
      | Please select any of the following sexual activities that apply to you, I ask this question because some sexual activities can increase your risk of infection. | None of the above##Submit |
      | How long have you had all of your symptoms for?                                                                   | For months                               |
      | Do you have any pain in your abdomen?                                                                             | No                                       |
      | Do you have or have you recently had a fever?                                                                     | No                                       |
      | Have you experienced any difficulty breathing?                                                                    | None of the above##Submit                |
      | Is your heart beating faster than usual?                                                                          | No                                       |
      | Have you felt dizzy or light-headed recently?                                                                     | No                                       |
      | Has there been a significant change in your bowel habits, lasting for a few days or more?                         | Yes                                      |
#      | Are you currently diagnosed with any of these bowel conditions?                                                   | No##Submit                               |
#      | Have either of your parents, or any siblings, ever been diagnosed with bowel cancer?                              | No                                       |
#      | Have you noticed that you're passing gas more than usual or not at all?                                           | None of the above                        |
#      | Have you taken any opioid painkillers recently, such as codeine or morphine?                                      | No                                       |
#      | Has there been a significant change in your bowel habits, lasting for a few days or more?                         | No                                       |
#      | Have you been diagnosed with primary sclerosing cholangitis?                                                      | No                                       |
#      | Are you feeling tired, unwell, lethargic or run down?                                                             | No                                       |
#      | Do you ever get stomach acid or food coming back up?                                                              | None of the above##Submit                |
#      | Do you have a fever?                                                                                              | No                                       |
#      | Have you gained or lost weight recently without trying to?                                                        | No                                       |
#      | Do you feel sick or have you vomited?                                                                             | None of the above##Submit                |
#      | Is your stomach bloated or swollen?                                                                               | None of the above##Submit                |
#      | Do you drink less than 5 glasses (1.2 litres) of water a day?                                                     | Yes                                      |
#      | On average, do you eat less than the recommended amount of fibre (5 servings of fruit and veg per day)?           | Yes                                      |
#      | For how long have you been experiencing all of your symptoms?                                                     | For months                               |
#      | Do you smoke cigarettes?                                                                                          | I've never smoked                        |
#      | Have you noticed anything unusual about your stools?                                                              | None of the above##Submit                |

    Then I verify the closure summary and click on continue button
      | text | Great, we're all done. Please remember, this service is only for general information purposes and isn't a personal or medical diagnosis. If your symptoms persist, change or worsen, or you are concerned seek further advice. |

    Then I click on view results to see the possible causes
    And Verify following possible causes are displayed
      | Piles or haemorrhoids         |
      | Something potentially serious |
    When I select on "Piles or haemorrhoids" cause with offset 100 in report
    Then I verify following conditions are displayed
      | Piles or haemorrhoids                                                 |
      | This can usually be treated by a pharmacist.                          |
      | Why this condition could be the potential cause?                      |
      | Some of your answers indicate that this condition could be the cause: |
      | Straining when passing stool                                          |
      | Fresh blood in stool                                                  |
      | Lump around anus                                                      |
      | Anus irritation                                                       |


    And I click on back button to move back to possible causes screen
    When I select on "Something potentially serious" cause with offset 500 in report
    Then I verify following conditions are displayed
      | Something potentially serious                    |
      | This usually requires seeing a GP.               |
      | Why this condition could be the potential cause? |
      | Change in bowel habit                            |
      | Straining when passing stool                     |
      | Fresh blood in stool                             |
      | Lump around anus                                 |
      | Anus irritation                                  |
    And I click on back button to move back to home
    Then I sign out from pulse app
