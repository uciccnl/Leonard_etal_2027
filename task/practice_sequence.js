function csvToJson(csv) {
    const lines = csv.split('\n').map(line => line.trim()).filter(line => line.length > 0);
    const planets = [];
    let currentPlanet = null;

    
    lines.forEach((line, index) => {
        const elements = line.split(',').map(element => element.trim());

      if (elements[0] === 'Planet') {
        const gainProbability1 = parseInt(elements[1], 10);
        const loseProbability1 = parseInt(elements[3], 10);
        const gainProbability2 = parseInt(elements[4], 10);
        const loseProbability2 = parseInt(elements[6], 10);

        currentPlanet = {
          card1: {
            gainProbability: gainProbability1,
            gainPoints: parseInt(elements[2], 10),
            loseProbability: loseProbability1,
            lose2points: 100 - gainProbability1 - loseProbability1,
            imageName: `media/drawn_images/option_bar_gain${elements[1]}_energy${elements[2]}_alien${elements[3]}.png`
          },
          card2: {
            gainProbability: gainProbability2,
            gainPoints: parseInt(elements[5], 10),
            loseProbability: loseProbability2,
            lose2points: 100 - gainProbability2 - loseProbability2,
            imageName: `media/drawn_images/option_bar_gain${elements[4]}_energy${elements[5]}_alien${elements[6]}.png`
          },
          trials: []
        };
        //console.log('Created planet:', currentPlanet); // Log the created planet object
        planets.push(currentPlanet);

      } else if (elements[0] === 'Trial' && currentPlanet) {
        currentPlanet.trials.push({
          cardShown: parseInt(elements[1], 10),
          cardSide: parseInt(elements[2], 10)
        });
        //console.log('Added trial to planet:', currentPlanet); // Log the trial addition
        } else if (elements[0] === 'Break30') {
        // break every 20 planets
        planets.push({
            type: 'Break', 
        });
       }
    });
    //console.log('Parsed planets:', planets); // Log the final parsed planets array
    return planets;
  }
  
  // Export the function for use in other files
  if (typeof module !== 'undefined') {
    module.exports = csvToJson;
  }







