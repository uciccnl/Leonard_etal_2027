const csvData_task = `
Planet,25,3,25,75,3,25
Trial,1,1
Trial,1,0
Trial,0,1
Trial,1,1
Trial,1,0
Planet,25,1,50,25,1,75
Trial,0,1
Trial,1,1
Trial,0,0
Trial,0,0
Trial,1,1
Planet,75,2,0,75,2,25
Trial,0,0
Trial,0,0
Trial,1,1
Trial,1,0
Trial,0,1
Planet,75,2,0,75,1,25
Trial,0,0
Trial,1,1
Trial,0,0
Trial,0,1
Trial,1,1
Planet,25,2,75,75,4,0
Trial,1,1
Trial,0,1
Trial,0,1
Trial,0,1
Trial,0,0
Planet,50,3,25,50,4,25
Trial,1,0
Trial,0,0
Trial,1,0
Trial,0,1
Trial,1,1
Planet,50,4,50,75,3,25
Trial,1,1
Trial,1,1
Trial,1,0
Trial,0,0
Trial,0,0
Planet,50,3,50,75,4,25
Trial,1,1
Trial,0,1
Trial,0,0
Trial,0,0
Trial,1,1
Planet,25,3,25,75,3,0
Trial,0,1
Trial,1,0
Trial,0,1
Trial,0,0
Trial,0,0
Planet,50,3,25,75,3,0
Trial,1,1
Trial,0,1
Trial,1,0
Trial,1,1
Trial,1,1
Planet,25,3,75,50,2,25
Trial,1,1
Trial,0,1
Trial,0,0
Trial,0,0
Trial,0,0
Planet,25,2,50,50,4,25
Trial,1,0
Trial,0,1
Trial,1,1
Trial,1,0
Trial,1,0
Planet,75,2,25,75,3,25
Trial,1,0
Trial,1,0
Trial,0,1
Trial,1,0
Trial,1,0
Planet,50,1,50,75,1,25
Trial,1,0
Trial,1,0
Trial,0,0
Trial,0,0
Trial,1,0
Planet,75,4,0,75,4,25
Trial,0,0
Trial,0,1
Trial,0,0
Trial,1,0
Trial,1,1
Planet,50,3,50,75,1,0
Trial,0,1
Trial,1,1
Trial,0,1
Trial,0,0
Trial,0,1
Planet,50,4,0,75,1,25
Trial,1,1
Trial,1,0
Trial,1,0
Trial,1,1
Trial,0,1
Planet,75,2,25,75,4,25
Trial,0,1
Trial,1,1
Trial,0,0
Trial,0,0
Trial,0,1
Planet,25,1,75,75,3,25
Trial,0,1
Trial,0,0
Trial,1,1
Trial,0,1
Trial,1,0
Planet,75,1,0,75,3,0
Trial,1,1
Trial,0,0
Trial,0,1
Trial,0,0
Trial,0,1
Break30
Planet,25,1,75,75,2,0
Trial,1,1
Trial,0,0
Trial,0,1
Trial,0,1
Trial,0,0
Planet,50,1,50,75,1,0
Trial,0,1
Trial,1,0
Trial,0,0
Trial,1,0
Trial,1,0
Planet,75,1,25,75,2,25
Trial,1,1
Trial,1,0
Trial,0,0
Trial,0,0
Trial,1,0
Planet,50,2,0,50,3,0
Trial,1,0
Trial,1,1
Trial,0,0
Trial,0,1
Trial,0,0
Planet,50,4,50,75,1,25
Trial,1,1
Trial,0,0
Trial,1,1
Trial,0,0
Trial,0,1
Planet,25,4,75,50,4,0
Trial,0,0
Trial,1,0
Trial,1,1
Trial,0,1
Trial,1,1
Planet,75,3,0,75,2,25
Trial,1,0
Trial,1,0
Trial,0,0
Trial,0,0
Trial,0,0
Planet,25,4,25,75,4,0
Trial,1,1
Trial,1,1
Trial,0,1
Trial,1,0
Trial,0,1
Planet,50,1,0,50,2,50
Trial,1,0
Trial,0,1
Trial,0,1
Trial,0,0
Trial,1,1
Planet,75,1,25,75,4,25
Trial,0,0
Trial,1,1
Trial,1,0
Trial,1,0
Trial,0,1
Planet,25,3,75,50,3,50
Trial,0,1
Trial,1,0
Trial,0,0
Trial,0,0
Trial,1,0
Planet,75,1,25,75,3,25
Trial,0,1
Trial,1,1
Trial,1,1
Trial,1,0
Trial,1,0
Planet,25,4,75,75,1,0
Trial,1,0
Trial,0,1
Trial,1,1
Trial,0,0
Trial,0,0
Planet,50,3,50,75,2,0
Trial,0,1
Trial,0,1
Trial,0,0
Trial,0,1
Trial,0,0
Planet,25,2,75,50,1,0
Trial,1,0
Trial,0,1
Trial,0,0
Trial,1,1
Trial,1,0
Planet,50,3,50,50,4,50
Trial,1,0
Trial,1,0
Trial,0,0
Trial,0,1
Trial,0,1
Planet,50,3,0,75,1,0
Trial,1,0
Trial,1,0
Trial,1,0
Trial,0,0
Trial,1,1
Planet,75,3,0,75,1,25
Trial,1,0
Trial,1,0
Trial,0,0
Trial,1,0
Trial,1,1
Planet,25,1,50,75,1,0
Trial,0,0
Trial,1,0
Trial,0,0
Trial,0,1
Trial,0,0
Planet,75,4,0,75,1,25
Trial,1,0
Trial,0,1
Trial,1,1
Trial,0,1
Trial,0,0
Break30
Planet,75,4,0,75,3,25
Trial,1,0
Trial,0,0
Trial,1,1
Trial,1,0
Trial,0,1
Planet,25,4,25,50,2,0
Trial,1,0
Trial,0,1
Trial,0,0
Trial,0,0
Trial,0,1
Planet,75,2,0,75,4,25
Trial,0,0
Trial,0,0
Trial,0,0
Trial,1,0
Trial,1,1
Planet,50,3,0,50,4,25
Trial,0,1
Trial,0,1
Trial,0,0
Trial,0,1
Trial,0,0
Planet,25,4,25,50,3,25
Trial,1,0
Trial,1,1
Trial,0,1
Trial,0,1
Trial,0,1
Planet,75,2,0,75,3,0
Trial,1,0
Trial,0,1
Trial,0,1
Trial,0,1
Trial,1,1
Planet,50,2,0,50,3,50
Trial,1,1
Trial,0,1
Trial,0,1
Trial,1,0
Trial,1,0
Planet,75,4,0,75,2,25
Trial,1,1
Trial,1,0
Trial,1,1
Trial,0,0
Trial,1,0
Planet,25,4,75,75,1,25
Trial,1,0
Trial,0,0
Trial,1,0
Trial,1,0
Trial,0,1
Planet,75,3,0,75,3,25
Trial,1,1
Trial,0,1
Trial,0,1
Trial,0,0
Trial,0,1
Planet,75,2,0,75,3,25
Trial,1,1
Trial,0,0
Trial,0,0
Trial,1,1
Trial,1,1
Planet,25,2,75,75,1,0
Trial,0,1
Trial,0,1
Trial,1,1
Trial,1,0
Trial,1,0
Planet,25,2,50,50,1,0
Trial,0,0
Trial,0,1
Trial,1,1
Trial,1,1
Trial,1,0
Planet,50,3,0,50,2,50
Trial,1,0
Trial,1,0
Trial,0,0
Trial,1,1
Trial,1,1
Planet,50,1,0,75,4,0
Trial,1,0
Trial,1,0
Trial,0,1
Trial,0,1
Trial,0,0
Planet,75,3,25,75,4,25
Trial,0,0
Trial,0,1
Trial,1,1
Trial,1,0
Trial,0,1
Planet,75,3,0,75,4,25
Trial,0,1
Trial,1,0
Trial,1,0
Trial,1,0
Trial,0,0
Planet,50,4,50,75,2,25
Trial,1,1
Trial,1,1
Trial,1,1
Trial,0,1
Trial,1,0
Planet,50,3,0,50,1,50
Trial,0,0
Trial,0,0
Trial,1,1
Trial,1,0
Trial,1,1
Planet,25,3,50,50,2,25
Trial,1,0
Trial,0,1
Trial,1,0
Trial,1,1
Trial,1,0`;

let task_timeline = []


// Use the csvToJson function to convert the CSV string to JSON.
const planets_task = csvToJson(csvData_task);

/* preload images */
var preload = {
    type: jsPsychPreload,
    images: all_images,
    audio: audio,
};
task_timeline.push(preload);

//var skip_task = {
    //type: jsPsychHtmlButtonResponse,
    //stimulus: "skip task!.",
    //choices: ['Skip task', 'Play task'],
    //on_finish: function(data) {
        // If 'Skip Instructions' was selected, end the instructions timeline
        //if(data.response === 0) {
            //jsPsych.endCurrentTimeline();
        //}
    //}
//};
//task_timeline.push(skip_task)


var instructions_keys = {
  type: jsPsychAudioButtonResponse,
  stimulus: 'media/instructions_keys_3.mp3',
  response_allowed_while_playing: false,
  choices: ['Continue'],
  prompt: '<b> The real game will start now. Get ready to respond with the keyboard! REMEMBER: Press the A key to choose the left card, and the K key to choose the right card </b>.'
};
task_timeline.push(instructions_keys);

let Break = {
    type: jsPsychAudioButtonResponse,
    stimulus: 'media/audio/break_audio.mp3',
    response_allowed_while_playing: false, 
    choices: ['Continue'],
    prompt: "<b> You can take a 1-minute break before continuing with the task. If you don't want to wait, just click on the Continue button. </b>.",
    trial_duration: 60000
};

// FUNCTION TO CREATE EACH PLANET TIMELINE//

function createPlanetTimeline(planet, index) {
  let planetTimeline = [];

// Conditional screen based on previous planet's energy level
let checkEnergyScreen = {
type: jsPsychHtmlKeyboardResponse,
stimulus: function() {
  let lastTrialData = jsPsych.data.get().filter({trial_type: 'choice-approach-avoidance'}).last(1).values().pop();
  // This condition checks if the previous planet's last trial had energy depleted.
  if (lastTrialData && lastTrialData.current_energy <= 0) {
    // If the condition is true, return the 'Out of Fuel' screen.
    return `<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/out_fuel_home_base.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>`;
  } else {
    // Otherwise, show the 'Planet Complete' screen
    return `<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/planet_complete.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>`;
  }
  },
  choices: "NO_KEYS",
  trial_duration: 2000
};
  // Insert the check energy screen only after the first planet
  if (index > 0) {
    planetTimeline.push(checkEnergyScreen);
  }
  //traveling to a new planet screen
  let traveling = {
    type: jsPsychHtmlKeyboardResponse,
    stimulus: '<div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center;"><img src="media/travel_to_new_planet.png" style="max-width: 90vw; max-height: 90vh; width: auto; height: auto; object-fit: contain;"></div>',
    trial_duration: 2000,
    choices: "NO KEYS",
    response_ends_trial: false,

    on_start: function(trial) {
    trial.data = trial.data || {};
    var audio = new Audio('media/traveling.wav');
    audio.play();
    trial.data.audio = audio;
},
    on_finish: function(data) {
    if (data.audio) {
        data.audio.pause();
        data.audio.currentTime = 0; // Reset audio playback
    }
}
};
  planetTimeline.push(traveling)
 
  // show play cards for each planet
  let cards_screen = {
    type: jsPsychHtmlKeyboardResponse,
    stimulus: `
    <div class="feedback-img" style="width: 90vw; height: 90vh; overflow: hidden; display: flex; justify-content: center; align-items: center; position: relative;">
      <img src="media/here_are_your_cards_blank.png" style="position: absolute; width: 100%; height: 100%; object-fit: cover; z-index: -1;">
      <div style="position: absolute; width: 80%; height: 60%; top: 50%; left: 50%; transform: translate(-50%, -50%); display: flex; justify-content: center; align-items: center;">
        <img src="${planet.card1.imageName}" style="width: 30%; height: auto;"> <!-- Left card -->
        <div style="flex-grow: 1;"></div> <!-- Spacer element that grows -->
        <img src="${planet.card2.imageName}" style="width: 30%; height: auto;"> <!-- Right card -->
      </div>
    </div>`,

    trial_duration: 5000,
    choices: "NO KEYS",
    response_ends_trial: false
  };
  planetTimeline.push(cards_screen);

  // Define the countdown steps
  let countdown = [3, 2, 1].map(number => {
    return {
    type: jsPsychHtmlKeyboardResponse,
    stimulus: function() {
  return `
          <div style="position: absolute; top: 30%; left: 50%; transform: translate(-50%, -50%); text-align: center;">
              <img src="media/startup.png" style="width: 30%; margin-bottom: 50px;">
            </div>
          <div style="position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); color: black; font-size: 48px; font-family: Arial, sans-serif;">
            <div>Get ready!</div>
            <br>
            <div>${number}</div>
          </div>
      </div>`;
    },
    trial_duration: 1000, // Each number shows for one second
    choices: "NO KEYS"
  };
});
planetTimeline = planetTimeline.concat(countdown);

let dayCounter = 1; // Starting day

// Iterate through each trial within the planet, stopping early if energy is depleted.
for (let i = 0; i < planet.trials.length && i < 5; i++) {
let trial = planet.trials[i];
let playCard = trial.cardShown === 0 ? planet.card1 : planet.card2;
let cardLeft = trial.cardSide === 0 ? playCard.imageName : waitCardImage;
let cardRight = trial.cardSide === 1 ? playCard.imageName : waitCardImage;

// Add trial data to the planet timeline.
  planetTimeline.push({
  type: jsPsychChoiceApproachAvoidancePlugin,
  on_start: function(trial) {
    let currentEnergy;
    if (i === 0) {
      currentEnergy = 3;
    } else {
      let lastTrialData = jsPsych.data.get().filter({trial_type: 'choice-approach-avoidance'}).last(1).values()[0];
      currentEnergy = lastTrialData ? lastTrialData.current_energy : 3;
    }
    trial.current_energy = currentEnergy
    console.log("Current energy at trial start:", trial.current_energy);

    let lastTrialData = jsPsych.data.get().filter({trial_type: 'choice-approach-avoidance'}).last(1).values().pop();
    if (currentEnergy <= 0) {
    jsPsych.endCurrentTimeline();
   } 
  },
  card_left: cardLeft,
  card_right: cardRight,
  day: `media/day_${dayCounter}.png`, // Dynamic day image based on the dayCounter var
  trial_duration: 5000,
  choices: ['a', 'k'],
  background: 'media/choice_background.png',
  planet_index: index,
  data: { practice: 0 },
  

  on_finish: function(data) {
    if (data.current_energy <= 0) {
      jsPsych.endCurrentTimeline()
   }
  }
});
dayCounter++; // Increment the day counter after each trial
}
  return planetTimeline;
}
// Create and append each planet's timeline.
planets_task.forEach((planet, index) => {
    if(planet.type === 'Break') {
        //add break screen to timeline
        task_timeline.push(Break)
    } else {
      //add normal planet timeline
      task_timeline.push({
          timeline: createPlanetTimeline(planet, index)
      });
    }

});
//end of real task


