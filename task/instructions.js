  
  let instructions_timeline = []
  
    /* preload images */
    var preload = {
      type: jsPsychPreload,
      message: 'Loading experiment',
      images: ['media/instructions_8_1.png','media/instructions_4_2.png','media/instructions_4_3.png','media/astronaut_2.png','media/energy_3.png','media/energy_5.png','media/you_were_robbed_blank_page.png','media/planet_complete.png','media/startup.png','media/gas-station.png','media/energy_0.png', 'media/robber_head_small.png','media/choice.png','media/cancel.png','media/planet.png','media/astronaut.png', 'media/welcome_to_task.png', 'media/instructions_1.png', 'media/instructions_2.png', 'media/instructions_3.png',
       'media/instructions_4.png', 'media/instructions_5.png','media/instructions_5_1.png','media/instructions_5_2.png','media/instructions_5_2_1.png','media/instructions_5_3.png','media/instructions_5_4.png','media/instructions_5_5.png','media/instructions_5_6.png','media/instructions_5_7.png', 'media/instructions_6.png','media/instructions_6_1.png','media/instructions_6_2.png', 'media/instructions_7.png',
       'media/instructions_8.png', 'media/instructions_9.png', 'media/instructions_10.png', 'media/knowledge_test1.png', 
      'media/knowledge_testA1.png', 'media/knowledge_testA2.png', 'media/knowledge_testA3.png', 'media/knowledge_testA4.png',
    'media/knowledge_testA5.png', 'media/knowledge_testA6.png', 'media/knowledge_testA7.png', 'media/knowledge_testA8.png',
  'media/knowledge_testA9.png', 'media/knowledge_testQ1.png', 'media/knowledge_testQ2.png', 'media/knowledge_testQ3.png', 'media/knowledge_testQ4.png',
'media/knowledge_testQ5.png', 'media/knowledge_testQ6.png', 'media/knowledge_testQ7.png', 'media/knowledge_testQ8.png', 'media/knowledge_testQ9.png',
'media/lets_practice.png'], 
       audio: ['media/audio/instructions_8_1.mp3','media/audio/instructions_4_3.mp3','media/audio/instructions_4_2.mp3','media/audio/knowledgetest_passed.mp3','media/audio/knowledgetest_failed.mp3','media/audio/knowledge_incorrect_A9.mp3','media/audio/knowledge_correct_A9.mp3','media/audio/knowledge_incorrect_A8.mp3','media/audio/knowledge_correct_A8.mp3','media/audio/knowledge_incorrect_A7.mp3','media/audio/knowledge_correct_A7.mp3','media/audio/knowledge_incorrect_A6.mp3','media/audio/knowledge_correct_A6.mp3','media/audio/knowledge_incorrect_A52.mp3','media/audio/knowledge_correct_A52.mp3','media/audio/knowledge_incorrect_A5.mp3','media/audio/knowledge_correct_A5.mp3','media/audio/knowledge_incorrect_A4.mp3','media/audio/knowledge_correct_A4.mp3','media/audio/knowledge_incorrect_A3.mp3','media/audio/knowledge_correct_A3.mp3','media/audio/knowledge_incorrect_A2.mp3','media/audio/knowledge_correct_A2.mp3','media/audio/knowledge_incorrect_A1.mp3','media/audio/knowledge_correct_A1.mp3','media/audio/knowledge_test_Q52.mp3','media/audio/instructions_1.mp3', 'media/audio/instructions_2.mp3', 'media/audio/instructions_3.mp3', 'media/audio/instructions_4.mp3',
      'media/audio/instructions_5.mp3','media/audio/instructions_5_1.mp3','media/audio/instructions_5_2.mp3','media/audio/instructions_5_2_1.mp3','media/audio/instructions_5_3.mp3','media/audio/instructions_5_4.mp3','media/audio/instructions_5_5.mp3','media/audio/instructions_5_6.mp3','media/audio/instructions_5_7.mp3', 'media/audio/instructions_6.mp3','media/audio/instructions_6_1.mp3','media/audio/instructions_6_2.mp3', 'media/audio/instructions_7.mp3', 'media/audio/instructions_8.mp3', 'media/audio/instructions_9.mp3',
    'media/audio/instructions_10.mp3', 'media/audio/knowledge_test_Q1.mp3', 'media/audio/knowledge_test_Q2.mp3', 'media/audio/knowledge_test_Q3.mp3', 'media/audio/knowledge_test_Q4.mp3', 'media/audio/knowledge_test_Q5.mp3',
'media/audio/knowledge_test_Q6.mp3', 'media/audio/knowledge_test_Q7.mp3', 'media/audio/knowledge_test_Q8.mp3', 'media/audio/knowledge_test_Q9.mp3', 'media/audio/knowledge_test1.mp3', 'media/audio/knowledge_test_Q10.mp3', 'media/audio/knowledge_correct_A10.mp3', 'media/audio/knowledge_incorrect_A10.mp3']
    };
    instructions_timeline.push(preload);

        // Start in fullscreen mode.
    instructions_timeline.push({
      type: jsPsychFullscreen,
      fullscreen_mode: true
    });

    /* define welcome message trial */
    var welcome = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: "Welcome to the experiment. Press any key to begin."
    };
    instructions_timeline.push(welcome);

//SKIP
//var skip_instructions_trial = {
    //type: jsPsychHtmlButtonResponse,
    //stimulus: "skip instructions!.",
    //choices: ['Skip Instructions', 'See Instructions'],
    //on_finish: function(data) {
         //If 'Skip Instructions' was selected, end the instructions timeline
       //if(data.response === 0) {
            //jsPsych.endCurrentTimeline();
        //}
    //}
//};

//instructions_timeline.push(skip_instructions_trial)


    //SHOW REVENGE OF THE ZORN INSTRUCTIONS// 
  var instructions_audio = {
  type: jsPsychInstructions,
        pages: [
          '<b>Please turn your audio on so you can hear the instructions</b>.'
        ],
        show_clickable_nav: true
    };   
    var welcome_text1 = {
      type: jsPsychHtmlKeyboardResponse,
      stimulus: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/welcome_to_task.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>' +
      "Press 'space' to continue",
      choices: [' ']
    };
    var instructions_1 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_1.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_1.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
      show_clickable_nav: true
    };  
    var instructions_2 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_2.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_2.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_3 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_3.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_3.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_4 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_4.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_4.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_4_2 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_4_2.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_4_2.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
      var instructions_4_3 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_4_3.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_4_3.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_1 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_1.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_1.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_2 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_2.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_2.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_2_1 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_2_1.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_2_1.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_3 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_3.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_3.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_4 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_4.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_4.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_5 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_5.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_5.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_6 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_6.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_6.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_5_7 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_5_7.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_5_7.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_6 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_6.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_6.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_6_1 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_6_1.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_6_1.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_6_2 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_6_2.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_6_2.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_7 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_7.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_7.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_8 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_8.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_8.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_8_1 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_8_1.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_8_1.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_9 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_9.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_9.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };
    var instructions_10 = {
      type: jsPsychAudioButtonResponse,
      stimulus: 'media/audio/instructions_10.mp3',
      response_allowed_while_playing: false,
      choices: ['Continue'],
      prompt: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/instructions_10.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    };

        var instructions = {timeline: [instructions_audio, welcome_text1, instructions_1, instructions_4_2, instructions_4_3, 
        instructions_5, instructions_5_1, instructions_5_2, instructions_5_2_1, instructions_5_3, instructions_5_4, instructions_5_5, instructions_5_6, instructions_5_7, instructions_6, instructions_6_1, instructions_6_2, instructions_7, instructions_8, instructions_8_1, instructions_9, instructions_10]}

    instructions_timeline.push(instructions)
