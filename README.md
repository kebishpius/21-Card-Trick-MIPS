# 21-Card Magic Trick (MIPS Assembly)

This project is a functional implementation of the "Twenty-One Number Trick" written in MIPS Assembly. 

## How it Works
The program uses mathematical convergence to guess a number between 1 and 21. After three rounds of the user identifying which column their number is in, the program "magically" identifies the card at the center of the deck (Index 10).

### Features:
- **Modular Design:** Includes functions for `put_cards_on_table`, `get_column`, and `get_cards_from_table`.
- **Java References:** Every MIPS function includes a commented Java implementation to bridge the logic between high-level and low-level programming.
- **Input Validation:** Ensures the user selects a valid column (1-3).

## How to Run
1. Download [MARS (MIPS Assembler and Runtime Simulator)](https://courses.missouristate.edu/kenvollmar/mars/).
2. Open `cards.asm` in MARS.
3. Assemble (F3) and Run (F5).
