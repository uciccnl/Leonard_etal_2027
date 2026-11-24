const jsPsychChoiceApproachAvoidancePlugin = (function(jspsych) {
  'use strict';
  
    const info = {
      name: "choice-approach-avoidance",
      parameters: {
        card_left: {
            type: jspsych.ParameterType.IMAGE,
            pretty_name: 'Card Left',
            default: undefined,
            description: 'The image for the left card option.'
        },
        card_right: {
            type: jspsych.ParameterType.IMAGE,
            pretty_name: 'Card Right',
            default: undefined,
            description: 'The image for the right card option.'
        },
        background: {
            type: jspsych.ParameterType.IMAGE,
            pretty_name: 'Background',
            default: null,
            description: 'The image to be used as the background.'
        },
        day: {
            type: jspsych.ParameterType.IMAGE,
            pretty_name: 'Day',
            default: null,
            description: 'The image to be used as the day number'
        }, 
        choices: {
            type: jspsych.ParameterType.KEYS,
            pretty_name: 'Choices',
            default: ['a', 'k'],
            description: 'The valid responses for this trial'
        },
        trial_duration: {
            type: jspsych.ParameterType.INT,
            pretty_name: 'Trial Duration',
            default: null,
            description: 'How long to show the trial'
        },
        current_energy: {
            type: jspsych.ParameterType.INT,
            pretty_name: 'Current Energy',
            default: null,
            description: 'The current energy level of the participant.'
        },
      },
    };
    class ChoiceApproachAvoidancePlugin {
      constructor(jsPsych) {
          this.jsPsych = jsPsych;
      }
      trial(display_element, trial) {
        //clear the display

display_element.innerHTML = '';

// Create the HTML for the background
var html = '<div class="background-img" style="position: relative; width: 90vw; height: 90vh; background-image: url(\'' + trial.background + '\'); background-size: cover; background-position: center center;">';

// Card container for both left and right cards, using flex to manage spacing
html += '<div style="position: absolute; width: 80%; height: 60%; top: 50%; left: 50%; transform: translate(-50%, -50%); display: flex; justify-content: center; align-items: center;">';
html += '<img src="' + trial.card_left + '" style="width: 30%; height: auto;">'; // Left card
html += '<div style="flex-grow: 1;"></div>'; // Spacer element that grows
html += '<img src="' + trial.card_right + '" style="width: 30%; height: auto;">'; // Right card
html += '</div>';

// Positioning the day image relative to the top-right of the background
html += '<div style="position: absolute; top: 3%; right: 5%; width: 10%; height: auto;">';
html += '<img src="' + trial.day + '" style="width: 100%; height: auto;">';
html += '</div>';

// Positioning the current energy image, clamped between 1 and 5
var clampedEnergy = Math.max(0, Math.min(trial.current_energy, 5));
html += '<div style="position: absolute; top: 5%; left: 50%; transform: translateX(-50%); width: 30%; height: auto;">';
html += '<img src="media/energy_' + clampedEnergy + '.png" style="width: 100%; height: auto;">';
html += '</div>';

// Close the background div
html += '</div>';

// Set the innerHTML of the display element to the generated HTML
display_element.innerHTML = html;



      var response = {
          rt: null,
          key: null,
      };

      var initial_energy = trial.current_energy;

      var response_made = false;
      var outcome = {
        chosen_image: null, 
        initial_energy: initial_energy,
        current_energy: trial.current_energy,
        loss: 0,
        response: response.key,
        day: trial.day 
      };
      // Set up the response listener
      var after_response = function(info) {
        // Handle the response
        response_made = true;
        jsPsych.pluginAPI.clearAllTimeouts(trial_timeout);

        outcome.key_press = info.key;
        outcome.rt = info.rt;

        // kill keyboard listeners
        if (typeof keyboardListener !== "undefined") {
          this.jsPsych.pluginAPI.cancelKeyboardResponse(keyboardListener);
        }

        // Generate the highlight HTML based on the chosen card
        var highlightHTML = '';
        if (info.key === 'a') {
            // Adjusted position for better alignment and responsiveness
            highlightHTML = '<div style="position: absolute; top: 50%; left: 25%; transform: translate(-50%, -50%);">';
            highlightHTML += '<img src="media/option_bar_highlight.png" style="width:30vw; height: auto;"></div>'; // Ensure the highlight size matches       the card
        } else if (info.key === 'k') {
            // Adjusted position for better alignment and responsiveness
            highlightHTML = '<div style="position: absolute; top: 50%; right: 25%; transform: translate(50%, -50%);">';
            highlightHTML += '<img src="media/option_bar_highlight.png" style="width:30vw; height: auto;"></div>'; // Ensure the highlight size matches the card
        }

        // Append the highlight to the display
        display_element.innerHTML += highlightHTML;

        // Wait for 30 miliseconds to show the highlight before continuing with feedback
        jsPsych.pluginAPI.setTimeout(function() {
            displayFeedback(info);  // Now define this function to handle feedback
        }, 500);
      };
      function displayFeedback(info) {

        // Cancel all key responses when feedback starts
        jsPsych.pluginAPI.cancelAllKeyboardResponses();
        
        var chosenImage = '';
        var choice = '';

        if (info.key === 'a') {
          chosenImage = trial.card_left;
          //console.log('Left key pressed.');
        } else if (info.key === 'k') {
          chosenImage = trial.card_right;
          //console.log('Right key pressed');
        } else {
          // handle no response 
          chosenImage = null;
          //console.log('No valid key press detected.');
        }

        outcome.chosen_image = chosenImage;
        //Energy change based on outcome
        if (chosenImage && chosenImage.includes('gain')) {
          choice = 'play';
          // Parse the filename to extract the probabilities and points
          var match = /option_bar_gain(\d+)_energy(\d+)_alien(\d+)\.png/.exec(chosenImage);
          if (match) {
            var gainProbability = parseInt(match[1], 10);
            var gainPoints = parseInt(match[2], 10);
            var loseProbability = parseInt(match[3], 10);
            var lose2points = 100 - gainProbability - loseProbability; 
  
            // Randomly determine the outcome based on the probabilities
            var randomPercent = Math.random() * 100;
            if (randomPercent < gainProbability) {
              // Gain points and set a max of 5
              outcome.current_energy = Math.min(outcome.current_energy + gainPoints, 5);
              outcome.loss = 0;
              //console.log('Gained points:', gainPoints);
            } else if (randomPercent < gainProbability + loseProbability) {
              // alien robbed you (lose all points)
              outcome.current_energy = 0;
              outcome.loss = 1;
              //console.log('Alien robbed you');
            } else if (randomPercent < gainProbability + loseProbability + lose2points) {
              //lose 2 points
              outcome.current_energy = Math.max(0, outcome.current_energy - 2);
              outcome.loss = 2; // energy cost of foraging
              //console.log('Lost two points');
            } 
          }
        } else if (chosenImage && chosenImage.includes('wait')) {
          choice = 'wait';
          // Subtract 1 point for 'wait' option
          outcome.current_energy = Math.max(0, outcome.current_energy - 1);
          outcome.loss = 1;
          //console.log('Chosen image is a wait option. Lose 1 point.');
        } else {
          // Handle other cases if necessary
          //console.log('No valid image chosen or other outcome.');
        }

        outcome.choice = choice;
  
        // Provide feedback based on the outcome
        var imagePath;
        if (outcome.chosen_image && outcome.chosen_image.includes('wait')) {
          imagePath = 'media/you_waited_blank.png'; // Feedback for choosing the wait option
        } else if (outcome.chosen_image === 'too_slow') {
          imagePath = 'media/too_slow_blank.png'; // Feedback for being too slow
        } else if (outcome.loss === 1 && outcome.current_energy === 0) {
          imagePath = 'media/you_got_robbed_blank.png'; // Feedback for being robbed 
        } else if (outcome.loss === 2) {
          imagePath = 'media/you_lost.png'; // Feedback for losing two points
        } else if (outcome.loss === 0 && outcome.chosen_image.includes('gain')) {
          // Construct the feedback image path dynamically based on the gainPoints
          imagePath = 'media/you_won_' + gainPoints + '_points.png'; // Feedback for gaining points
        }

        // Ensure that the updated energy level is clamped between 1 and 5
        var updatedEnergy = Math.max(0, Math.min(outcome.current_energy, 5));
        var energyImagePath = 'media/energy_' + updatedEnergy + '.png'; // Path to the updated energy image

        //calculate energy change 
        var energy_change = outcome.current_energy - outcome.initial_energy;

        // Create HTML string with feedback and updated energy images
        var feedbackHtml = '<div style="position: relative; width: 90vw; height: 90vh;">' +
        '<img src="' + imagePath + '" style="position: absolute; top: 0; left: 0; width: 100%; height: 100%;">' +
        '<img src="' + energyImagePath + '" style="position: absolute; top: 10px; left: 50%; transform: translateX(-50%); z-index: 10; width: 60%;">' + 
        '</div>';
        // Set the innerHTML of the display element to the feedback HTML
        display_element.innerHTML = feedbackHtml;
  
      // End the trial after the feedback is displayed
        jsPsych.pluginAPI.setTimeout(function() {
          jsPsych.finishTrial({
            chosen_image: outcome.chosen_image,
            initial_energy: outcome.initial_energy,
            current_energy: outcome.current_energy, // Include current_energy in the trial data
            energy_change: energy_change,
            loss: outcome.loss,
            key_press: outcome.key_press,
            rt: outcome.rt,
            planet_index: trial.planet_index,
            choice: outcome.choice 
          });
        }, 2000);
      };
      // Start the response listener
      jsPsych.pluginAPI.getKeyboardResponse({
        callback_function: after_response,
        valid_responses: trial.choices,
        rt_method: 'performance',
        persist: false,
        allow_held_key: false
      });

      // Set a timeout to end the trial if no response is made within the trial duration
      var trial_timeout = jsPsych.pluginAPI.setTimeout(function() {
        if (!response_made) {
          jsPsych.pluginAPI.cancelAllKeyboardResponses();
          // If no response has been made, show the "too slow" image and deduct a point
          var new_energy = Math.max(0, outcome.current_energy - 1); // Ensure energy doesn't go below 0
          outcome.loss = 1;
          outcome.chosen_image = 'too slow';
          outcome.current_energy = new_energy; //update current energy
          outcome.key_press = null;

          var updatedEnergy = Math.max(0, Math.min(outcome.current_energy, 5));
          var energyImagePath = 'media/energy_' + updatedEnergy + '.png'; // Path to the updated energy image

          // Create HTML string with feedback (slow) and updated energy image 
          var feedbackHtml = '<div style="position: relative; width: 90vw; height: 90vh;">' +
          '<img src="media/too_slow_blank.png" style="width: 90vw; height: 90vh;">' +
          '<img src="' + energyImagePath + '" style="position: absolute; top: 10px; left: 50%; transform: translateX(-50%); z-index: 10; width: 60%;">' + 
          '</div>';
          // Set the innerHTML of the display element to the feedback HTML
          display_element.innerHTML = feedbackHtml;
  

        //calculate energy change 
        var energy_change = outcome.current_energy - outcome.initial_energy;
        
        //end trial after showing too slow image 
        jsPsych.pluginAPI.setTimeout(function() {
          jsPsych.finishTrial({
            chosen_image: outcome.chosen_image,
            initial_energy: outcome.initial_energy, 
            current_energy: outcome.current_energy, // Include current_energy in the trial data
            energy_change: energy_change,
            loss: outcome.loss,
            key_press: outcome.key_press,
            rt: outcome.rt,
            planet_index: trial.planet_index,
            choice: outcome.choice
        });
      }, 1000);
    }
  }, trial.trial_duration);
  }
};

ChoiceApproachAvoidancePlugin.info = info;
return ChoiceApproachAvoidancePlugin;

})(jsPsychModule);
