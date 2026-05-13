<img width="263" height="309" alt="image" src="https://github.com/user-attachments/assets/899b3872-c526-42f6-a9d6-ed0f8dfd63b1" />

# MIPS Assembly Calculator (MARS)

A simple command-line calculator written in MIPS assembly language and executed using the MARS simulator.

It performs basic arithmetic operations on two integer inputs and runs in a loop until the user chooses to exit.

---

## Features

- Addition
- Subtraction
- Multiplication
- Division
- Division by zero handling
- Input validation for menu selection
- Continuous operation loop

---

## How It Works

The program follows these steps:

1. Prompts the user to enter the first number
2. Prompts the user to enter the second number
3. Displays a menu of operations:
   - 1: Addition
   - 2: Subtraction
   - 3: Multiplication
   - 4: Division
4. Performs the selected operation
5. Displays the result
6. Asks the user if they want to continue or exit

---

## Error Handling

- Invalid operation selection returns the user to the menu
- Division by zero displays an error message and prevents execution
- Invalid continuation input is rejected and re-prompted

---

## How to Run

1. Open MARS MIPS Simulator
2. Load the file `project.asm`
3. Assemble the program
4. Run the program

---

## Example Run

Enter the first number: 10  
Enter the second number: 5  

Choose operation:  
1. Addition  
2. Subtraction  
3. Multiplication  
4. Division  
Enter choice: 3  

Result = 50  

---

## Tech Stack

- MIPS Assembly Language
- MARS Simulator

---

## Project Structure

project.asm    -> Main source code  
README.md      -> Project documentation  

---

## Author

Mina, Computer Science & Artificial Intelligence student  
Build. Break. Learn. 
