```                                          
      _/_/_/    _/_/    _/_/_/  _/      _/   
   _/        _/    _/    _/    _/_/  _/_/    
    _/_/    _/_/_/_/    _/    _/  _/  _/     
       _/  _/    _/    _/    _/      _/      
_/_/_/    _/    _/  _/_/_/  _/      _/                                  
```
![Godot Engine](https://img.shields.io/badge/godotengine-%23478CBF.svg?style=for-the-badge&logo=godotengine&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-%23FCC624.svg?style=for-the-badge&logo=linux&logoColor=black)

SAIM (**S**imple **Aim**) is an intentionally minimal aim trainer built around a few of my simple goals:

- All offline
- Minimal
- Highly customisable
- High performance, low latency, stable frame timing
- Portable binary
- Linux as first-class platform

_Currently in a beta release state_

## Why?

I was never happy with any of the options for aim trainers right now, most are heavy, slow, and move away from the idea of simply training your aim. That's why I wanted to make one that was just simple, clean and fast

I just wanted it to be: `open, pick a scenario, aim`

## Preview:
 
![](.github/screenshot_in_game.png)
![](.github/screenshot_menu.png)
![](.github/screenshot_selector.png)

 <img width="540" height="304" alt="output" src="https://github.com/user-attachments/assets/2620f10c-bc9d-442d-bafd-f40b330b7735" />

## Quick start guide

Download and run the latest release on the right ->

Go through menus with `WASD` navigation, `space` for select, `tab/esc` for back

Settings are all changed with ordinary text editors of the `.ini` files stored next to the binary (which are included in the releases)

> Sensitivity is 1:1 with Overwatch, I suggest https://www.mouse-sensitivity.com/ if you want it to be the same as another game 

## Features:

### Performant

Startup time, frame timing, and latency, are high priorities for me so you can run SAIM with other games running, so far on my (average) system I measure >1 second startup, 2000 fps with steady frame times

The goal of this isn't really for 2000 fps standalone, although that is a plus. It's designed so it can live while another game is hogging CPU and GPU resources while remaining playable, although this change more with your selected scheduler/OS

### All config through `.ini` files

I always hated running through settings menus, so all config is done in `.ini` files stored next to the binary. I chose this system for making settings easier to inspect, edit, back up and share

#### Config explained

The current config files are:

`config.ini` - The core game configuration

For horizontal field of view, set `fov` under `[video]` in `config.ini`: degrees from 10 to 170, `103` by default (the same framing as Overwatch's horizontal 103). Out-of-range values are clamped with an in-game warning. Restart SAIM after editing.

`hitmarker.ini` - The configuration for the on-hit/kill effects

`crosshair.ini` - For the static crosshair

`scenario_config/` - Where each scenario's config file goes by name. These will hot-reload when exiting and entering a scenario or pressing `r` (some things may not update)

### Plugins system

The core is intentionally minimal, so more can be added onto it. Plugins designed around running native GDScript files, which are able to add any functionality Godot engine supports.

The system is intentionally designed **without sandboxing**, all extensions are unsafe, both for flexibility and freedom altough it comes at the cost of no protection (all extensions have the same permission of the engine itself). But all plugins are _expected_ to be in plain text for easy auditing (and editing) through the plugin loader's implementatio.

> All extensions are intended to be reviewed or received by a trustworthy source before use.

Included is an example one `sensitivity_randomiser` which is an sample implementation of an intentionally hacky sensitivity randomiser

## Plans for the future:

- [x] Being able to support custom scenarios through drag and drop
- [ ] Add a timer/challenge mode to scenario play, as well as scoring
- [ ] Add in score history and graph plotting
- [ ] Fully customisable everything
	+ Working on hit sounds, target/arena rendering etc.
- [ ] Better Wayland support on Linux
	+ Seems currently to be an issue with Godot's wayland implementation (?) especially with high polling rate mice which seem to drop inputs
 
**Feel free to message me anything on discord! @`.gov.au`**


