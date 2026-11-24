  
  let quiz_timeline = []
  
    /* preload images */
    var preload = {
      type: jsPsychPreload,
      message: 'Loading Quiz',
      images: ['media/instructions_8_1.png','media/instructions_4_2.png','media/instructions_4_3.png','media/astronaut_2.png','media/energy_3.png','media/energy_5.png','media/you_were_robbed_blank_page.png','media/planet_complete.png','media/startup.png','media/gas-station.png','media/energy_0.png', 'media/robber_head_small.png','media/choice.png','media/cancel.png','media/planet.png','media/astronaut.png', 'media/welcome_to_task.png', 'media/instructions_1.png', 'media/instructions_2.png', 'media/instructions_3.png',
       'media/instructions_4.png', 'media/instructions_5.png','media/instructions_5_1.png','media/instructions_5_2.png','media/instructions_5_2_1.png','media/instructions_5_3.png','media/instructions_5_4.png','media/instructions_5_5.png','media/instructions_5_6.png','media/instructions_5_7.png', 'media/instructions_6.png','media/instructions_6_1.png','media/instructions_6_2.png', 'media/instructions_7.png',
       'media/instructions_8.png', 'media/instructions_9.png', 'media/instructions_10.png', 'media/knowledge_test1.png', 
      'media/knowledge_testA1.png', 'media/knowledge_testA2.png', 'media/knowledge_testA3.png', 'media/knowledge_testA4.png',
    'media/knowledge_testA5.png', 'media/knowledge_testA6.png', 'media/knowledge_testA7.png', 'media/knowledge_testA8.png',
  'media/knowledge_testA9.png', 'media/knowledge_testQ1.png', 'media/knowledge_testQ2.png', 'media/knowledge_testQ3.png', 'media/knowledge_testQ4.png',
'media/knowledge_testQ5.png', 'media/knowledge_testQ6.png', 'media/knowledge_testQ7.png', 'media/knowledge_testQ8.png', 'media/knowledge_testQ9.png',
'media/lets_practice.png'], 
       audio: ['media/audio/incorrect_answer.mp3','media/audio/instructions_8_1.mp3','media/audio/instructions_4_3.mp3','media/audio/instructions_4_2.mp3','media/audio/knowledgetest_passed.mp3','media/audio/knowledgetest_failed.mp3','media/audio/knowledge_incorrect_A9.mp3','media/audio/knowledge_correct_A9.mp3','media/audio/knowledge_incorrect_A8.mp3','media/audio/knowledge_correct_A8.mp3','media/audio/knowledge_incorrect_A7.mp3','media/audio/knowledge_correct_A7.mp3','media/audio/knowledge_incorrect_A6.mp3','media/audio/knowledge_correct_A6.mp3','media/audio/knowledge_incorrect_A52.mp3','media/audio/knowledge_correct_A52.mp3','media/audio/knowledge_incorrect_A5.mp3','media/audio/knowledge_correct_A5.mp3','media/audio/knowledge_incorrect_A4.mp3','media/audio/knowledge_correct_A4.mp3','media/audio/knowledge_incorrect_A3.mp3','media/audio/knowledge_correct_A3.mp3','media/audio/knowledge_incorrect_A2.mp3','media/audio/knowledge_correct_A2.mp3','media/audio/knowledge_incorrect_A1.mp3','media/audio/knowledge_correct_A1.mp3','media/audio/knowledge_test_Q52.mp3','media/audio/instructions_1.mp3', 'media/audio/instructions_2.mp3', 'media/audio/instructions_3.mp3', 'media/audio/instructions_4.mp3',
      'media/audio/instructions_5.mp3','media/audio/instructions_5_1.mp3','media/audio/instructions_5_2.mp3','media/audio/instructions_5_2_1.mp3','media/audio/instructions_5_3.mp3','media/audio/instructions_5_4.mp3','media/audio/instructions_5_5.mp3','media/audio/instructions_5_6.mp3','media/audio/instructions_5_7.mp3', 'media/audio/instructions_6.mp3','media/audio/instructions_6_1.mp3','media/audio/instructions_6_2.mp3', 'media/audio/instructions_7.mp3', 'media/audio/instructions_8.mp3', 'media/audio/instructions_9.mp3',
    'media/audio/instructions_10.mp3', 'media/audio/knowledge_test_Q1.mp3', 'media/audio/knowledge_test_Q2.mp3', 'media/audio/knowledge_test_Q3.mp3', 'media/audio/knowledge_test_Q4.mp3', 'media/audio/knowledge_test_Q5.mp3',
'media/audio/knowledge_test_Q6.mp3', 'media/audio/knowledge_test_Q7.mp3', 'media/audio/knowledge_test_Q8.mp3', 'media/audio/knowledge_test_Q9.mp3', 'media/audio/knowledge_test1.mp3', 'media/audio/knowledge_test_Q10.mp3', 'media/audio/knowledge_correct_A10.mp3', 'media/audio/knowledge_incorrect_A10.mp3']
    };
    quiz_timeline.push(preload);


//SKIP
//var skip_quiz_trial = {
    //type: jsPsychHtmlButtonResponse,
    //stimulus: "skip quiz!.",
    //choices: ['Skip quiz', 'See quiz'],
    //on_finish: function(data) {
        // If 'Skip Instructions' was selected, end the instructions timeline
       //if(data.response === 0) {
            //jsPsych.endCurrentTimeline();
        //}
    //}
//};

//quiz_timeline.push(skip_quiz_trial)

    //COMPREHENSION QUESTIONS// ANSWER TRUE OR FALSE AND GIVE FEEDBACK

    var knowledge_test_1 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test1.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/knowledge_test1.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    quiz_timeline.push(knowledge_test_1)

    var knowledge_test_Q1 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q1.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> There are two potential PLAY cards that you can play on each planet. </p>" +
    '<br>' + '<img src="media/planet.png" width=200vw></div>',
      choices: ['True', 'False'],

      //determine correct response 0 = True and False = 1
    on_finish: function(data) {
        if (data.response == 0) {
            data.correct = true;
        } else {
            data.correct = false;
        } 
    }
  };
    //this function returns feedback based on response given
    var knowledge_feedback_Q1 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A1.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/instructions_5.png' width='800px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is true that there are two cards in play on each planet. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 7000 : 4000; // 7000ms for correct, 4000ms for incorrect
        },
    };
    var loop_node1 = {
        timeline: [knowledge_test_Q1, knowledge_feedback_Q1],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node1)
    
    var knowledge_test_Q2 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q2.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> You are given BOTH planet cards on each day you spend on a planet. </p>" +
    '<br>' + "<p><img src='media/instructions_5.png' width='800px'; height: '200px'></img></p>",
      choices: ['True', 'False'],

      on_finish: function(data) {
        if (data.response == 1) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };

    var knowledge_feedback_Q2 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A2.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/instructions_8.png' width='800px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is false because you get one play card on each day, or you can WAIT, at the cost of one fuel unit.</p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 10000 : 4000; 
        },
    };

    var loop_node2 = {
        timeline: [knowledge_test_Q2, knowledge_feedback_Q2],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node2)
          
    var knowledge_test_Q3 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q3.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> You have 5 SECONDS to make each choice. </p>" +
    '<br>' + '<img src="media/choice.png" width=200vw></div>',
      choices: ['True', 'False'],

      on_finish: function(data) {
        if (data.response == 0) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };

    var knowledge_feedback_Q3 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A3.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/instructions_8.png' width='800px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is true that you have 5 seconds to make a choice on each round. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 8000 : 4000; 
        },
    };
    var loop_node3 = {
        timeline: [knowledge_test_Q3, knowledge_feedback_Q3],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node3)

    var knowledge_test_Q4 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q4.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> Your goal on each planet is to survive, meaning you must have at least one fuel unit through all 5 days. </p>" +
    '<br>' + '<img src="media/energy_1.png" width=800vw></div>',
      choices: ['True', 'False'],

      on_finish: function(data) {
        if (data.response == 0) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };
    var knowledge_feedback_Q4 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A4.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/planet_complete.png' width='800px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is true that your goal is to survive through all 5 days on each planet! </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 7000 : 4000; 
        },
    };
    var loop_node4 = {
        timeline: [knowledge_test_Q4, knowledge_feedback_Q4],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
        quiz_timeline.push(loop_node4);


    var knowledge_test_Q5 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q5.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> The Zorn minion can steal all your fuel in one day. </p>" +
    '<br>' + '<img src="media/robber_head_small.png" width=200vw></div>',
      choices: ['True', 'False'],

      on_finish: function(data) {
        if (data.response == 0) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };
    var knowledge_feedback_Q5 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A5.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/you_were_robbed_blank_page.png' width='800px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is true that The Zorn minion can steal all your fuel in one day! </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 7000 : 4000; 
        },
    };

    var loop_node5 = {
        timeline: [knowledge_test_Q5, knowledge_feedback_Q5],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node5)

    var knowledge_test_Q52 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q52.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> You can also fail to survive each planet if you run out of fuel, either by losing games that take away your fuel, or by Waiting when you only have 1 fuel left. </p>" +
    '<br>' + '<img src="media/energy_0.png" width=800vw></div>',
      choices: ['True', 'False'],

      on_finish: function(data) {
        if (data.response == 0) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };

    var knowledge_feedback_Q52 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A52.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/gas-station.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is true that you can also fail to survive each planet if you run out of fuel, either by losing games that take away your fuel, or by Waiting when you only have 1 fuel left. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 13000 : 4000; 
        },
    };
    var loop_node52 = {
        timeline: [knowledge_test_Q52, knowledge_feedback_Q52],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node52)

    var knowledge_test_Q6 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q6.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> Your tank can hold up to 6 fuel units. </p>" +
    '<br>' + '<img src="media/gas-station.png" width=200vw></div>',
      choices: ['True', 'False'],

      on_finish: function(data) {
        if (data.response == 1) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };
    var knowledge_feedback_Q6 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A6.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/energy_5.png' width='800px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is false because your tank can hold up to 5 fuel units. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 8000 : 4000; 
        },
    };
    var loop_node6 = {
        timeline: [knowledge_test_Q6, knowledge_feedback_Q6],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node6)

    var knowledge_test_Q7 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q7.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> You start each planet with 1 fuel unit. </p>" +
    '<br>' + '<img src="media/gas-station.png" width=200vw></div>',
      choices: ['True', 'False'], 

      on_finish: function(data) {
        if (data.response == 1) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };
    var knowledge_feedback_Q7 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A7.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/energy_3.png' width='800px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is false because you start each planet with 3 fuel units. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 8000 : 4000; 
        },
    };
    var loop_node7 = {
        timeline: [knowledge_test_Q7, knowledge_feedback_Q7],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node7)

    var knowledge_test_Q8 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q8.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> You can get more fuel for your ship by playing the cards and gaining fuel drops.  </p>" +
    '<br>' + '<img src="media/startup.png" width=200vw></div>',
      choices: ['True', 'False'],

      on_finish: function(data) {
        if (data.response == 0) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };
    var knowledge_feedback_Q8 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A8.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/startup.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is true that you can get more fuel for your ship by playing the cards AND winning fuel drops after playing it. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 11000 : 4000; 
        },
    };
    var loop_node8 = {
        timeline: [knowledge_test_Q8, knowledge_feedback_Q8],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node8)

    var knowledge_test_Q9 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q9.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> Your fuel units carry over between PLANETS. </p>" +
    '<br>' + '<img src="media/gas-station.png" width=200vw></div>',
      choices: ['True', 'False'], 

      on_finish: function(data) {
        if (data.response == 1) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };
    var knowledge_feedback_Q9 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A9.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/startup.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is FALSE because each planet starts fresh with 3 fuel units. Fuel can only be used on the exact <b> PLANET </b> it is earned. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 11000 : 4000; 
        },
    };

    var loop_node9 = {
        timeline: [knowledge_test_Q9, knowledge_feedback_Q9],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node9)

    var knowledge_test_Q10 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/knowledge_test_Q10.mp3',
      response_allowed_while_playing: false,
      prompt: "<p> <b> True or False? </b> </p>" +
      "<p> If you play this card, you will <b> FOR SURE </b> win 1 fuel drop!   </p>" +
    '<br>' + '<img src="media/drawn_images/option_bar_gain50_energy1_alien25.png" width=400vw></div>',
      choices: ['True', 'False'], 

      on_finish: function(data) {
        if (data.response == 1) {
          data.correct = true;
        } else {
          data.correct = false;
        } 
      }
    };

    var knowledge_feedback_Q10 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: function(){
        var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct; 
        var feedback_audio_correct = new Audio('media/audio/knowledge_correct_A10.mp3');
        var feedback_audio_incorrect = new Audio('media/audio/incorrect_answer.mp3'); 
        if(last_resp_correct) {
          feedback_audio_correct.play();
          return "<p><img src='media/drawn_images/option_bar_gain50_energy1_alien25.png' width='400px'; height: '200px'></img></p>" +
               "<p align='center'><b>CORRECT!</b> It is FALSE because even though winning 1 fuel drop is the most likely outcome, there is also a chance that you could either lose 2 fuel drops or get robbed by the alien. </p>"; 
        } else {
          feedback_audio_incorrect.play();
          return "<p align='center'><img src='media/cancel.png' width='200px'; height: '800px'></img></p>" +
               "<p align='center'><b>INCORRECT.</b> Please try again. </p>"; 
      }},
      choices: "NO_KEYS",
      trial_duration: function(){
          var last_resp_correct = jsPsych.data.get().last(1).values()[0].correct;
          return last_resp_correct ? 14000 : 4000; 
        },
    };
    var loop_node10 = {
        timeline: [knowledge_test_Q10, knowledge_feedback_Q10],
        loop_function: function(data) {
          // Only repeat if the last response was incorrect
          var last_resp_correct = jsPsych.data.get().filter({trial_type: "audio-button-response"}).last(1).values()[0].correct;
          return !last_resp_correct;
        }
      };
      quiz_timeline.push(loop_node10)
      
var knowledgetest_passed = {
  type: jsPsychAudioButtonResponse, 
  stimulus: 'media/audio/knowledgetest_passed.mp3',
  prompt: 
  `
      <p><b>Congratulations! Because you answered all the questions correctly, let's go and play the real game. Please do not close this window or get distracted. Try your best! </b><p>
         
      ` + '<img src="media/astronaut.png" width=200vw></div>',
  choices: [' '],
  response_allowed_while_playing: false,
  trial_duration: 13000, 
};
    quiz_timeline.push(knowledgetest_passed)
