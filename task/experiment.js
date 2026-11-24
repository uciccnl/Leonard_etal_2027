var jsPsych = initJsPsych({
  use_webaudio: false,
  override_safe_mode: true,
  on_trial_start: function(data) {
    var interaction_data = jsPsych.data.getInteractionData();
    var blur_events = interaction_data.filter({ event: 'blur' });
    var focus_events = interaction_data.filter({ event: 'focus' });
    var fullscreenenter_events = interaction_data.filter({ event: 'fullscreenenter' });
    var fullscreenexit_events = interaction_data.filter({ event: 'fullscreenexit' });
    jsPsych.data.get().addToLast({ interactions: interaction_data.csv() });
    jsPsych.data.get().addToLast({ blur_events: blur_events.csv() });
    jsPsych.data.get().addToLast({ focus_events: focus_events.csv() });
    jsPsych.data.get().addToLast({ fullscreenenter_events: fullscreenenter_events.csv() });
    jsPsych.data.get().addToLast({ fullscreenexit_events: fullscreenexit_events.csv() });
  },
    on_interaction_data_update: function (data) {
      var interaction_data = jsPsych.data.getInteractionData();
      var blur_events = interaction_data.filter({ event: 'blur' });
      var focus_events = interaction_data.filter({ event: 'focus' });
      var fullscreenenter_events = interaction_data.filter({ event: 'fullscreenenter' });
      var fullscreenexit_events = interaction_data.filter({ event: 'fullscreenexit' });
      jsPsych.data.get().addToLast({ interactions: interaction_data.csv() });
      jsPsych.data.get().addToLast({ blur_events: blur_events.csv() });
      jsPsych.data.get().addToLast({ focus_events: focus_events.csv() });
      jsPsych.data.get().addToLast({ fullscreenenter_events: fullscreenenter_events.csv() });
      jsPsych.data.get().addToLast({ fullscreenexit_events: fullscreenexit_events.csv() });
    },

  on_finish: function() {
    // Construct the URL for redirection
    if (age < 18) { 
    var qualtrics_url = `https://nyu.qualtrics.com/jfe/form/SV_3V4IP5CNMKK6WRU?subject_ID=${encodeURIComponent(subject_ID)}&participant_ID=${encodeURIComponent(participant_ID)}&age=${encodeURIComponent(age)}&gender=${encodeURIComponent(gender)}`; 
    } else {
    var qualtrics_url = `https://nyu.qualtrics.com/jfe/form/SV_40J51aoFLiJu8Tk?subject_ID=${encodeURIComponent(subject_ID)}&participant_ID=${encodeURIComponent(participant_ID)}&age=${encodeURIComponent(age)}&gender=${encodeURIComponent(gender)}`; 
    }
    // Display the end message
    document.body.innerHTML = "<p><center> This is the end of the Space Adventure game. You will be redirected to a short survey in a few seconds. Click on 'LEAVE SITE' if you see a pop-up message. </center></p>";

    // Redirect to the Qualtrics survey after 10 seconds
    setTimeout(function() { location.href = qualtrics_url }, 10000);
  }
});

// Capture information from the URL variables
var subject_ID = jsPsych.data.getURLVariable('subject_ID'); // From Spark 
var participant_ID = jsPsych.data.getURLVariable('participant_ID'); // From Spark 
var age = jsPsych.data.getURLVariable('age'); // From Spark 
var gender = jsPsych.data.getURLVariable('gender'); // From Spark 

// Add captured properties to the data
jsPsych.data.addProperties({
  subject_id: subject_ID,
  participant_id: participant_ID, 
  age: age, 
  gender: gender
});

    var main_timeline = [];


    /* init connection with pavlovia.org */
    var pavlovia_init = {

      type: jsPsychPavlovia,
      command: "init",
    };
    main_timeline.push(pavlovia_init);


  // add instructions, practice and real task to the timeline

main_timeline.push({timeline: instructions_timeline});

main_timeline.push({timeline: practice_timeline});

main_timeline.push({timeline: quiz_timeline});

main_timeline.push({timeline: task_timeline});


    /* finish connection with pavlovia.org */
var pavlovia_finish = {
        type: jsPsychPavlovia,
        command: "finish"
    };
main_timeline.push(pavlovia_finish);


// Start the experiment
jsPsych.run(main_timeline);
