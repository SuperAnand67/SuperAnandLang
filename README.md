# SuperAnandLang

<p align="center">
  <img src="assets/superanandlang-logo.png" alt="SuperAnandLang logo" width="650">
</p>

<p align="center">
  <strong>An experimental programming language built from scratch with C, Flex, and Bison.</strong>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/Language-C-blue.svg" alt="Language: C">
  <img src="https://img.shields.io/badge/File%20Extension-.sal-green.svg" alt="SAL file extension">
</p>

---

## 📖 About

**SuperAnandLang** is a small statement-based programming language written in C. It uses Flex for lexical analysis and Bison for parsing, with a symbol table for variable management.

Source files use the `.sal` extension.

## ✨ Features

- Integer variable declaration, initialization, and reassignment
- Integer input using `giveme`
- Arithmetic expressions with `+`, `-`, `*`, and `/`
- Operator precedence and parentheses
- Floating-point literals
- Compound assignment operators
- Postfix `++` and `--` operators
- String literals, escape sequences, and concatenation
- Single-line and multiline comments
- `whatis` output statements
- Runtime and syntax error reporting
- VS Code syntax highlighting for `.sal` files

## 🛠️ Prerequisites

Install the following tools on Ubuntu or Debian:

```bash
sudo apt update
sudo apt install gcc flex bison make
```

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/SuperAnand67/SuperAnandLang.git
cd SuperAnandLang
```

### 2. Build the interpreter

```bash
make
```

This creates the `superanandlang` executable.

### 3. Run a program

```bash
./superanandlang test.sal
```

Run the interpreter interactively:

```bash
./superanandlang
```

Exit the interpreter with:

```superanandlang
exit()
```

Run a different source file with Make:

```bash
make run TEST_FILE=sample.sal
```

## Language Guide

Every statement ends with a semicolon (`;`), except `exit()`.

### Output

Use `whatis` to print strings, integers, floating-point values, expressions, or variable values.

```superanandlang
whatis "Hello, World!";
whatis 293;
whatis 220 - 10 + 5;
whatis 7.8;
```

Floating-point literals are displayed with exactly four decimal places:

```text
7.8000
```

> Floating-point literals can be printed directly with `whatis`. They are not currently supported as arithmetic expressions or variable values.

### Variables

Declare a variable and assign an integer value with `believe`:

```superanandlang
believe x = 10;
believe y = 20;

whatis x;
whatis y;
```

Variables can be declared without an initial value:

```superanandlang
believe z;
believe a, b;
```

Assign a value before reading or modifying an uninitialized variable:

```superanandlang
z = 50;
whatis z;
```

Reassign an existing variable directly:

```superanandlang
x = 100;
whatis x;
```

### Arithmetic

```superanandlang
whatis 10 + 20;
whatis 50 - 10;
whatis 5 * 6;
whatis 100 / 5;
whatis (10 + 5) * 2;
```

Supported compound assignments:

```superanandlang
believe x = 10;

x += 5;
x -= 2;
x *= 3;
x /= 3;

whatis x;
```

Postfix increment and decrement:

```superanandlang
believe x = 10;

x++;
whatis x;

x--;
whatis x;
```

### Strings

Combine string literals using `+`:

```superanandlang
whatis "Hello" + "World!";
whatis "Super" + "Anand" + "Lang";
```

Concatenate a string with an integer variable or expression:

```superanandlang
believe x = 20;

whatis "The value of x is: " + x;
whatis "Result: " + (10 + 20);
```

Supported escape sequences:

| Escape | Result |
| --- | --- |
| `\n` | New line |
| `\t` | Tab |
| `\"` | Double quote |
| `\\` | Backslash |

### Input

Use `giveme` to read an integer:

```superanandlang
believe number;

whatis "Enter a number: ";
giveme number;
whatis "You entered: " + number;
```

### Comments

Single-line comments begin with `$$`:

```superanandlang
$$ This is a single-line comment
whatis "Visible output";
```

Multiline comments begin and end with `$`:

```superanandlang
$ This is a
  multiline comment $

whatis "Hello World!";
```

## Complete Example

```superanandlang
$$ Welcome to SuperAnandLang

believe x = 10;
believe y = 20;
believe result = x + y;

whatis "Calculation Result:";
whatis result;

x++;
whatis x;

whatis "Super" + "Anand" + "Lang";
whatis 7.8;

exit()
```

## VS Code Extension

The [`superanandlang-code`](superanandlang-code) extension provides syntax highlighting for `.sal` files.

Extension features include:

- SuperAnandLang keywords
- Integer and floating-point literals
- Strings and escape sequences
- Operators and comments
- Bracket matching

### Installation

Install the packaged extension:

```bash
code --install-extension ./superanandlang-code-0.0.3.vsix
```

You can also open VS Code and use **Extensions → Install from VSIX...**, then select the packaged extension.

## Project Structure

```text
.
├── assets/                         # Images and project assets
├── superanandlang-code/            # VS Code language extension
├── lexical.l                       # Flex lexer rules
├── parser.y                        # Bison grammar and interpreter actions
├── symbol.c / symbol.h             # Symbol-table implementation
├── test.sal                        # Main example program
├── sample.sal                      # Small example program
├── Makefile                        # Build and run commands
└── superanandlang-code-0.0.3.vsix  # Packaged VS Code extension
```

## How It Works

```text
SAL Source File
      │
      ▼
Lexical Analysis — Flex
      │
      ▼
Syntax Analysis — Bison
      │
      ▼
Symbol Table
      │
      ▼
Expression Evaluation
      │
      ▼
Console Output
```

## Current Limitations

- String variables are not supported
- Floating-point variables and arithmetic are not yet supported
- No conditional statements
- No loops
- No user-defined functions
- No arrays
- No static type checking
- No intermediate representation or machine-code generation

## Build Commands

| Command | Description |
| --- | --- |
| `make` | Build `superanandlang` |
| `make run` | Build and run `test.sal` |
| `make run TEST_FILE=sample.sal` | Run a specific source file |
| `make clean` | Remove generated binaries and parser files |

## Contributing

Bug reports and pull requests are welcome. When reporting a bug, include:

1. A minimal `.sal` reproduction.
2. The command you used.
3. The expected output.
4. The actual output or error.

## License

This project is licensed under the [MIT License](LICENSE).

## Author

Created by **Anand** ([SuperAnand67](https://github.com/SuperAnand67)).

---

<p align="center"><strong>SuperAnandLang — Building a programming language, one token at a time.</strong></p>
