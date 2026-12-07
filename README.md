# Cloud Alert
<img height="250" alt="image" src="https://github.com/user-attachments/assets/e41db075-d386-41f5-b0a4-3f92e16a10c2" /><br>
A game in which you have to take care of carrots and protect them from the unpredictable weather.

**[==> Game page](https://devma7e1.itch.io/cloud-alert)**

## How to run the game
To run the game, visit [the game page link](https://devma7e1.itch.io/cloud-alert) in a modern web browser. The game runs entirely in the web browser. You can start playing by pressing the big, red play button labeled **Run game**.

## How to play the game
When you first start the game, you're going to receive 4 free carrot seeds. To start playing, all you have to do is plant each seed by clicking on an empty plot of dirt.

The carrots require two things to grow: **sunlight** and **water**.

Each level of growth requires a different amount of sunlight (displayed as **ENRGY** in the game) and water (displayed as **WATER**). Each carrot can handle at most 10 units of sunlight and 10 units of water over the required amount for their level of growth. If a carrot receives more water or sunlight than it can handle, it starts to get damaged.

The lowest temperature that these carrots can handle is 5°C. The lowest possible temperature is 1°C. Oftentimes, when it is raining, temperatures drop rapidly and can easily reach 1°C. Any temperature below 5°C will start to rapidly damage your carrots.

Rain cannot start above 14°C, but temperatures can rise above that during rain. The sun starts to shine when the temperature is above 12°C.

At some point, you are going to have to protect your carrots from the weather. To the left of the garden, you can find a big, blue roll of material. That is the tarp. Dragging it on top of the garden places it above the carrots and stops the weather from affecting them. This means that any carrots that are getting damaged will now be protected, but any carrots that were benefiting from the weather will stop receiving sunlight and/or water.

When your carrots reach maturity, you can exchange them for carrot seeds by dragging them on top of the chute labeled   **CARROT -> CARROT SEEDS** that can be found in the top-right.

## How to read the `Weather-Tron 3000™`
In the bottom-right corner, you can find the `Weather-Tron 3000™` weather data display. Reading the data displayed by it is, in fact, very simple.

1. ### Reading the current temperature
    The temperature is displayed in the bottom-right corner of the weather data display with red text.
2. ### Reading the atmospheric pressure
    Since knowing the absolute value of atmospheric pressure is not very helpful, the `Weather-Tron 3000™` instead displays its progression in time. The blue dotted line marks the last relevant data point that has been recorded. 
    
    Atmospheric pressure directly controls the temperature, which means that you can somewhat predict if it is going to rise or plummet by looking at the graph. Rising pressure leads to rising temperatures and plummeting pressure leads to lower temperatures.

## Why I made this game
I wanted to try making a game with a weather system that was based on constantly changing weather values. My idea was for the weather system of the game to produce weather events that could be predicted by analyzing the weather data produced by the engine but still be unpredictable enough that it doesn't get boring too quickly.

## How I made this game
This game is made using the Godot game engine. The art assets are made using Piskel.

## How does the weather work
The weather system of the game is heavily based on random number generation and is quite complex.
Internally, the game has seven variables that relate to the weather:

| Friendly name | Internal variable name |
---------------------|----------------------------------
| Atmospheric pressure | value |
| Bias towards higher atmospheric pressure | bias_up |
| Bias towards lower atmospheric pressure | bias_down |
| Temperature | temperature |
| Humidity | humidity |
| Currently raining | raining |
| Currently in a storm | storm |

All of these variables affect every other variable in different ways. For example:

- When temperature is low, **bias_up** rises
- When atmospheric pressure rises, **temperature** also rises
- When atmospheric pressure plummets, **temperature** follows
- When atmospheric pressure is high and temperature is low, **temperature** rises even if atmospheric pressure is not rising
- When humidity is high and temperature is low enough, rain begins
- etc.