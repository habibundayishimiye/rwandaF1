# Rwanda F1

<img src="logo/rwf1-logo.svg" alt="RwF1 logo" width="320">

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

- Six drivers to choose from, and you can give yours a name
- Crowds with varied faces, hair and clothes who wave, clap, film and jump, and cheer louder when you pass or overtake
- Detailed F1 cars with a visible driver, halo, steering wheel, sponsors and race numbers
- Pit building, race control tower, covered grandstands, light masts, footbridges and big screens
- Over 5,000 trees (acacia, eucalyptus, shade trees, banana plants and palms) that sway in the wind, drawn with instancing and three levels of detail
- Volumetric clouds that drift with the wind and throw moving shadows on the hills and track
- Three layers of shadow maps: sharp beside the car, wide over the hills (High graphics)
- Global illumination: light bounces off grass, red soil and track, with soft darkening where things meet
- Screen reflections on the wet track, car paint and glass, and bloom around bright lights (High graphics)
- Particles: tyre smoke, red dust, flying soil, rain spray, sparks and turbo flames
- "Rwanda Grand Prix F1 2031" on boards, walls, bridges and the road itself
- 3D awards ceremony with trophies, flags, a fanfare, confetti and spray (press Enter to skip)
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

The whole game is in `index.html`: styles, text, track, people, cars, physics, rivals and sound. People, buildings and crowd sounds are all generated in code, with no downloaded models or recordings. The RwF1 logo files are in `logo/`. There is no build step. The game uses [Three.js](https://threejs.org) 0.160.0.
