# Password Authentication System (8086 Assembly)

This project is a prototype password authentication system developed in **8086 Assembly language** as part of the **Computer Infrastructure and Organization** course[cite: 4]. It demonstrates low-level CPU operations, memory management, and basic security concepts using the **EMU8086** emulator[cite: 4].

## 🎯 Project Overview
The system provides a secure login interface where users must provide a valid username and password to gain access[cite: 4]. It focuses on practicing XOR encryption, string handling, and DOS interrupt applications[cite: 4].

## ✨ Features
*   **Secure Input Handling:** 
    *   The username is read with a standard character echo[cite: 3, 4].
    *   The password input is read without an echo, displaying asterisks (`*`) instead to maintain privacy[cite: 3].
*   **Robust Backspace Support:** Includes a manual visual delete sequence (Backspace-Space-Backspace) for both the username and password fields to handle user errors gracefully[cite: 3].
*   **XOR Encryption:** Implements character-by-character encryption using a single-byte key (`0x55`)[cite: 3, 4].
*   **Length & Character Validation:** Automatically denies access if the input length is incorrect or if individual characters do not match the stored, encrypted credentials[cite: 3].

## 🛠️ Technical Implementation
The system architecture is divided into Input, Processing, Comparison, and Output layers[cite: 4].

### DOS Interrupts Used (INT 21h)
*   **AH=01h:** Read character with echo for the username field[cite: 3, 4].
*   **AH=08h:** Read character without echo for the password field[cite: 3].
*   **AH=09h:** Displaying strings and system messages[cite: 3, 4].
*   **AH=02h:** Displaying individual characters (`*`) and handling visual backspaces[cite: 3].
*   **AH=4Ch:** Terminating the program[cite: 4].

### Security Logic
The system uses a reversible XOR encryption method for educational purposes[cite: 4]. The password is encrypted immediately upon input before being stored in the buffer using the logic: `EncryptedChar = InputChar XOR 0x55`[cite: 3].

## 💻 System Requirements
*   **Emulator:** EMU8086[cite: 4]
*   **Memory Model:** Small (EXE memory model)[cite: 3]
*   **Architecture:** x86 (16-bit)[cite: 4]

## 📂 Project Structure
*   `or.asm`: The main source file containing the data segment (stored credentials), stack, and authentication logic[cite: 3].
*   `README.md`: Project documentation.
