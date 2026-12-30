# Rwanda F1

A 3D racing game in the browser, inspired by the African Grand Prix planned for Bugesera, Rwanda.

This is an unofficial fan-made game. The track layout is imagined, and the teams, drivers and sponsors are invented.

## Play

Open `index.html` in a modern browser. An internet connection is needed the first time, because Three.js and the fonts load from a CDN.

## Game modes

- **Grand Prix:** 3, 5 or 10 laps against nine computer-controlled rivals from different countries
- **Championship:** four races in sun, rain and night, with points saved between visits
- **Time trial:** race the ghost of your best lap
- **Bugesera road tour:** drive your F1 car among moto-taxis, bicycles, buses and roadside spectators

## Controls

| Action | Key |
|---|---|
| Drive | Arrow keys or WASD |
| Boost | Space |
| Drift (hold while steering) | Shift or X |
| Turbo | E |
| Fix the engine | F |
| Fix the wheels | G |
| Call a pit stop | T |
| Choose soft, medium or hard tyres | 1, 2, 3 |
| Repair damage on or off | 4 |
| Engine service on or off | 5 |
| Change camera | C |
| Look back (hold) | B |
| Return to the track | R |
| Sound on or off | M |
| Pause | P or Esc |

Phones and tablets show touch buttons.

Gamepads work too: left stick steers, right trigger goes, left trigger brakes, A is boost, B or RB drifts, X is turbo, Y changes camera, LB looks back, D-pad up and down fix the engine and wheels, and Start pauses.

## Features

- Sunny, rain and night races; rain makes the track slippery
- Coins to collect and a garage with four lasting upgrades
- Eight awards to unlock
- Drifting that charges a turbo: hold longer for a bigger one
- Jump ramps, turbo pads and green repair pads, marked on the minimap
- Quick engine and wheel repairs while you drive: 3 seconds at reduced power
- Pit stops with a crew, tyre choice, repairs and engine service
- Track limits, collision and wrong-way penalties, and championship points
- 15 countries to race for
- English and Kinyarwanda
- High and Low graphics settings

## Code

Everything is in `index.html`: styles, text, track, cars, physics, rivals and sound. There is no build step. The game uses [Three.js](https://threejs.org) 0.160.0.
