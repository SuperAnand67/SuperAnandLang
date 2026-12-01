# SuperAnandLang

<img src="assets/superanandlang-logo.png" alt="SuperAnandLang logo" width="750">

**SuperAnandLang** is an experimental, statement-based programming language implemented from scratch with **C, Flex, and Bison**. It uses `.sal` source files and supports variables, arithmetic, strings, input/output, comments, and postfix/compound operators.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## Features

- Integer variables and reassignment
- Integer input with `giveme`
- Arithmetic expressions with `+`, `-`, `*`, `/`, and parentheses
- Compound assignments: `+=`, `-=`, `*=`, `/=`
- Postfix increment and decrement: `++`, `--`
- String literals and concatenation
- Floating-point literals
- Single-line (`$$`) and multiline (`$ ... $`) comments
- Runtime checks for undefined variables, uninitialized variables, and division by zero
- A Visual Studio Code extension for `.sal` syntax highlighting

## Prerequisites

Install GCC, Flex, Bison, and GNU Make:

```bash
sudo apt update
sudo apt install gcc flex bison make
```

## Build

```bash
git clone https://github.com/SuperAnand67/SuperAnandLang.git
cd SuperAnandLang
make
```

This creates the `superanandlang` executable.

## Run

Run a source file:

```bash
./superanandlang test.sal
```

Run the interpreter interactively:

```bash
./superanandlang
```

Exit it with:

```superanandlang
exit()
```

You can also specify another `.sal` file at build/run time:

```bash
make run TEST_FILE=sample.sal
```

## Language Guide

Every statement ends with a semicolon (`;`), except `exit()`.

### Output

Use `whatis` to print an integer, float, or string:

```superanandlang
whatis "HelloWorld!";
whatis 293;
whatis 220 - 10 + 5;
whatis 7.8;
```

### Variables

Declare and initialize a variable with `believe`:

```superanandlang
believe x = 10;
believe y = 20;
whatis x + y;
```

Declare variables without initializing them:

```superanandlang
believe z;
believe a, b;
```

An uninitialized variable cannot be read or modified until it receives a value:

```superanandlang
z = 50;
whatis z;
```

Variables must be declared before reassignment:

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

Compound assignment is available:

```superanandlang
believe x = 10;
x += 5;
x -= 2;
x *= 3;
x /= 3;
whatis x;
```

Postfix increment and decrement are also available:

```superanandlang
x++;
whatis x;
x--;
whatis x;
```

### Strings

Strings can be concatenated with one another or with integer expressions:

```superanandlang
whatis "Hello" + "World!";

believe x = 20;
whatis "The value of x is: " + x;
whatis "Result: " + (10 + 20);
```

String escape sequences include `\n`, `\t`, `\"`, and `\\`.

### Input

Use `giveme` to read an integer into an initialized or declared variable:

```superanandlang
believe name;
whatis "Enter a number: ";
giveme name;
whatis "You entered: " + name;
```

### Comments

```superanandlang
$$ This is a single-line comment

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
exit()
```

## VS Code Syntax Highlighting

The repository includes a VS Code extension in [`superanandlang-code`](superanandlang-code). It recognizes `.sal` files and highlights keywords, numbers, strings, operators, and comments.

### Install the packaged extension

```bash
code --install-extension ./superanandlang-code-0.0.3.vsix
```

Alternatively, in VS Code choose **Extensions → Install from VSIX...** and select `superanandlang-code-0.0.3.vsix`.

To edit or package the extension locally:

```bash
cd superanandlang-code
code --install-extension .
```

## Project Structure

```text
.
├── assets/                 # README and project assets
├── superanandlang-code/    # VS Code language-support extension
├── lexical.l               # Flex lexer rules
├── parser.y                # Bison grammar and interpreter actions
├── symbol.c / symbol.h     # Symbol-table implementation
├── test.sal                # Main example program
├── sample.sal              # Small example program
├── Makefile                # Build and run commands
└── superanandlang-code-0.0.3.vsix
```

## How It Works

```text
SAL source
  → Flex lexical analysis
  → Bison parsing
  → Symbol-table management
  → Expression evaluation
  → Console output
```

## Current Limitations

- Strings are literals and cannot be stored in variables
- No conditionals or loops
- No user-defined functions
- No arrays or static type checking
- No intermediate representation or machine-code generation
- Some string-expression combinations are intentionally limited

## Cleaning the Build

```bash
make clean
```

## Contributing

Bug reports and pull requests are welcome. Please include a reproducible `.sal` program and the expected and actual output.

## Author

Created by **Anand** ([SuperAnand67](https://github.com/SuperAnand67)).

## License

This project is licensed under the [MIT License](LICENSE).

*SuperAnandLang — Building a programming language, one token at a time.*
