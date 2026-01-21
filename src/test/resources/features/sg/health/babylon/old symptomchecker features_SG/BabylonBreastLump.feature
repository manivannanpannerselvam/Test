#@babylon_breast_lump @OnePulseRegression @pulseRegression @refactorTest @OPUATRegressionSG @ignore

Feature: Verify the BabyLon Maligant Neoplasm Breast lump workflow is working as expected
  Following condition should meet to run this script:
  Age:54
  Sex:Female
  Country:Singapore

  Scenario: User should be able to access Babylon from Pulse app and perform Breast lump workflow
    Given I assign "${pulse.babylon.breastlump.username}" to variable "PULSE_EMAIL"
#    Given I generate random number and assign to variable "RANDOM_NUMBER"
#    And I calculate age of the user is 54 in "dd-MM-yyyy" format from current date and assign to variable "DOB"
#    And I assign value to following variables
#      | USER_NAME     | pulsesgqa+${RANDOM_NUMBER}@gmail.com |
#      | USER_PASSWORD | Pas$1234                             |
#      | DOB           | ${DOB}                               |
#    And I register to pulse using API
    And User has pulse app
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}     |
      | Password |  ${Password.text}  |
    And User clicks on signin button
   # Then I wait for 55 sec
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
 #   And I navigate to Babylon Page and Accept TermsAndCondition
#    Then I enter babylon registration details
#      | FirstName | Pulse  |
#      | LastName  | QA     |
#      | Gender    | Female |
#    And I confirm the registration
    And I navigate to Babylon Symptoms Page
  #  Then I wait for 2 sec
    Then I enter "Breast Lump" symptoms on Babylon screen And select "A lump or mass under the skin of the breast"
   # When I handle questions and answer
    #  | Is there any other related symptom you’d like to tell me about? | No |
    Then I click on Ok button after noting the caseid:
      | text | Thanks for taking part in user testing. Please record the following case id |
    Then I handle questions and answer
    #  | Are you pregnant?                                                                     | No                              |
    #  | Are you currently breastfeeding?                                                      | No                              |
      | Have you had any pain in your breasts?                                                | No                              |
      | Have you noticed any of the following changes in your breast(s)?                      | Nipple pointing inwards##Submit |
      | Does your breast feel hot to touch?                                                   | No                              |
      | Have you had any discharge from your nipple recently?                                 | Yes                             |
      | How would you describe your nipple discharge?                                         | Bloody or blood-stained         |
      | Have either of your parents, or any siblings, ever been diagnosed with breast cancer? | Yes                             |
      | Has your mother, or any sisters, ever been diagnosed with ovarian cancer?             | No                              |
      | Can you feel a lump in your armpit?                                                   | Yes                             |
      | Have you gained or lost weight recently without trying to?                            | No                              |
      | Have you recently injured your breast?                                                | No                              |

    #  | Have you noticed any change to your vision?                                           | No                              |


      | How long have you had all of your symptoms for?                         | For weeks                       |
      | Do you have or have you recently had a fever?                                          | No                              |
      | Does the slightest knock or bump cause you to bruise?                                 | No                              |
      | Do you have pain in your bones?                                                       | No                              |
      | Do you have a significantly weakened immune system due to an existing condition or from taking medication? | No         |
    #  | Do you have a headache?| No                              |
    #  | Do you have a rash?| No                              |
    #  | Have you been shivering intensely or uncontrollably? |
    #  | Are your lymph glands swollen?                                                        | No                              |
    #  | Do you feel sick or have you vomited?                                                 | None of the above##Submit       |
    #  | Has your appetite changed recently?                                                   | None of the above               |
    #  | Do you smoke cigarettes?                                                              | I've never smoked               |
    #  | Are you feeling tired, unwell, lethargic or run down?                                 | No                              |



    Then I verify the closure summary and click on continue button
      | text | If your symptoms persist, change or worsen, or you are concerned seek further advice. |

    Then I click on view results to see the possible causes
    And Verify following possible causes are displayed
      | Something potentially serious |
      | Breast abscess                |
    When I select on "Something potentially serious" cause with offset 100 in report
    Then I verify following conditions are displayed
      | Something potentially serious                                         |
      | This usually requires seeing a GP.                                    |
      | Why this condition could be the potential cause?                      |
      | Some of your answers indicate that this condition could be the cause: |
      | Lump or mass in armpit                                                |
      | Inverted nipple                                                       |
      | Blood-stained nipple discharge                                        |
      | Family history of breast cancer                                       |
      | Breast lump                                                           |

    And I click on back button to move back to possible causes screen
    When I select on "Breast abscess" cause with offset 500 in report
    Then I verify following conditions are displayed
      | Breast abscess                                   |
      | This usually requires seeing a GP urgently.      |
      | Why this condition could be the potential cause? |
      | Lump or mass in armpit                           |
      | Inverted nipple                                  |
      | Blood-stained nipple discharge                   |
      | Breast lump                                      |

    And I click on back button to move back to home
    Then I sign out from pulse app
