<div align="center">

# Castle Escape - Escape Python's Grasp

![Python](https://img.shields.io/badge/Python-3-3670A0?style=for-the-badge&logo=python&logoColor=ffdd54)
![License: MIT](https://img.shields.io/badge/License-MIT-green)

*A command-line, interface-based escape game built with [Python](https://www.python.org/).*

</div>

## Features

1. The `subprocess`, `sys`, and `platform` modules are used to give the player an improved experience by clearing all previous actions from the screen and allowing a smooth exit midway through the game.

2. The `timer` module is used to pause the game momentarily at times.

3. Everything is built to be descriptive so anyone can look at the code and have an, at least, basic understanding of its functionality.  The rooms and everything related to them are held within the `room_values.py` file.

## The Stack

| Category | Details |
| --- | --- |
| Language | Python 3, Nix |
| Standard Libraries | `os`, `sys`, `platform`, `timer` |
| Architecture | Modular packages under ./gameplay_elements/ |
| Interface | Terminal / command-line (Unix-like) |
| Tooling | Git, Nix Flake |
| License | MIT |

## Project Structure

```text
├── flake.nix        # Used for fetching libraries and running the program
├── castle_escape.py # Entry point; imports all necessary modules
├── room_values.py   # All available information relating to each room
└── LICENSE
```

## Prerequisites

Nix must be installed on your machine.

### Caveat

This application is meant to be usable on both Unix/Unix-like operating systems as well as Windows, however everything is built and tested on a Unix-like operating system.

### Applications and Software

- **Nix** - Download from [Nix](https://nixos.org/download/#nix)

### Download and run

Make sure Nix is downloaded on your system

```bash
git clone https://github.com/BenjaminSLS/CLI-Escape-Nix

cd CLI-Escape-Nix

nix run .
```

### Play the Game

1. During any dialog press enter to move forward.

2. Either the number next to or typing the name of a location can be used to move to it.

3. Typing 'exit' allows you to exit the game.

4. Whether a piece of text is capitalized or not never matters within the game.

## What I Learned

- **Modular design:** splitting game logic into separate modules under `room_values.py` taught me to separate concerns and keep files readable.
- **Standard library fluency:** used `subprocess`, `system`, `timer`, and `sys` to clear the terminal and handle clean mid-game exits without external dependencies.
- **Robust input handling:** made commands case-insensitive and accepted both numbers and names for navigation, improving usability.
- **Documentation and version control:** wrote user-facing install/play instructions and tracked the project with Git.

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

Copyright (c) 2026- Benjamin (Ben) LaShell
