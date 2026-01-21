#@babylon_postmenopause_bleed @OnePulseRegression @pulseRegression

Feature: Verify the BabyLon Maligant Neoplasm postmenopause bleed workflow is working as expected
  Following condition should meet to run this script:
  Age:74
  Sex:Female
  Country:Singapore

  Scenario: User should be able to access Babylon from Pulse app and perform Postmenopausal Bleed workflow
    Given I assign "${pulse.babylon.postmenopause.username}" to variable "PULSE_EMAIL"
    And I assign "${parity.password}" to variable "USER_PASSWORD"
#    And I calculate age of the user is 74 in "dd-MM-yyyy" format from current date and assign to variable "DOB"
#    And I assign value to following variables
#      | USER_NAME     | pulsesgqa+${RANDOM_NUMBER}@gmail.com |
#      | USER_PASSWORD | Pas$1234                             |
#      | DOB           | ${DOB}                               |
#    And I register to pulse using API
    Given User has pulse app
    When I navigate to login page
    When I login into pulse app with below details
      | UserName | ${PULSE_EMAIL}             |
      | Password | ${USER_PASSWORD}           |
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
   # Then I click skip button
    Then I wait for 6 sec
    And I navigate to Babylon Page and Accept TermsAndCondition
#    Then I enter babylon registration details
#      | FirstName | Pulse  |
#      | LastName  | QA     |
#      | Gender    | Female |
#    And I confirm the registration

   # And I confirm the registration
   # Then I wait for 2 sec
    Then I enter "Postmenopausal bleeding" symptoms on Babylon screen And select "Bleeding from the vagina despite having already gone through the menopause"
   # When I handle questions and answer
   #   | Is there any other related symptom you’d like to tell me about? | No |
    Then I click on Ok button after noting the caseid:
      | text | Thanks for taking part in user testing. Please record the following case id |
    Then I handle questions and answer
      | Have you noticed any unusual vaginal discharge?                                                             | No                        |
      | Do you have any pain in or around your vagina?                                                              | No     |
     # | Are you taking a Combined Oral Contraceptive pill?                                                          | No                        |
      | Do you have any pain in your abdomen?                                                                       | No                        |
      | Do you have a body mass index (BMI) over 30 or has a medical professional told you that you're obese?       | No                        |
      | Have you noticed any unusual changes in your mood recently?                                                 | No                        |
      | Do you have lots of hair growth in places that would be unusual for women, such as the face, chest or back? | No                        |
      | Are you having any hot flushes?                                                                             | No                        |
      | Have you been noticeably sweating more than usual?                                                          | None of the above##Submit |
      | Have you been diagnosed with any of these women's health conditions?                                        | No##Submit                |
      | Do you have an obvious lump in or around your vagina?                                                       | No                        |
      | How long have you had all of your symptoms for?                                                             | For days                  |
      | Do you do less than 30 minutes of moderate or vigorous exercise a week?                                     | No                        |
      | Have you noticed any vaginal dryness?                                                                       | No                        |
     # | Has your mother, or any sisters, ever been diagnosed with endometrial cancer?                               | No                        |
    #  | Have you noticed any vaginal dryness?                                                                       | No                        |
    #  | Do you do less than 30 minutes of moderate or vigorous exercise a week?                                     | No                        |
      | Has your mother, or any sisters, ever been diagnosed with endometrial cancer?                               | No                        |
      | Have you noticed a reduction in your desire to have sex?                                                    | No                        |
      | After sex, are you experiencing any vaginal bleeding?                                                       | No                        |


     # | Have you ever had sex (vaginal or anal)?                                                                    | Yes                       |
     # | Have you had sex (vaginal or anal) in the past 6 months?                                                    | No                        |
     # | Please select any of the following sexual activities that apply to you                                      | None of the above##Submit |
     # | Have you ever been diagnosed with a sexually transmitted infection?                                         | No                        |
     # | For how long have you been experiencing all of your symptoms?                                               | For days                  |
     # | Have you been diagnosed with beta thalassaemia?                                                             | No                        |
     # | Has your mother, or any sisters, ever been diagnosed with ovarian cancer?                                   | No                        |
     # | Have you noticed any of the following around your genitals?                                                 | None of the above##Submit |

    Then I verify the closure summary and click on continue button
      | text | If your symptoms persist, change or worsen, or you are concerned seek further advice. |

    Then I click on view results to see the possible causes
    And Verify following possible causes are displayed
      | Benign endometrial polyp      |
      | Something potentially serious |
      | Thinning of the vaginal walls |
    #  | Thinning of the vaginal walls |
    #  | Chlamydia            |
    #  | Lichen Sclerosus              |
    When I select on "Benign endometrial polyp" cause with offset 100 in report
    Then I verify following conditions are displayed
      | Benign endometrial polyp                                              |
      | This usually requires seeing a GP.                                    |
      | Why this condition could be the potential cause?                      |
      | Some of your answers indicate that this condition could be the cause: |
      | Vaginal bleeding after the menopause                                  |

    And I click on back button to move back to possible causes screen
    When I select on "Something potentially serious" cause with offset 500 in report
    Then I verify following conditions are displayed
      | Something potentially serious                    |
      | This usually requires seeing a GP.               |
      | Why this condition could be the potential cause? |
      | Vaginal bleeding after the menopause             |

    And I click on back button to move back to home
    Then I sign out from pulse app