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

Source files use the `.sal` extension. You can write simple programs, perform calculations, work with variables and strings, read input, and control program flow with conditional blocks.

## ✨ Features

- Integer variable declaration, initialization, and reassignment
- Integer input using `giveme`
- Arithmetic expressions with `+`, `-`, `*`, and `/`
- Operator precedence and parentheses
- Floating-point literals for direct output
- Compound assignment operators (`+=`, `-=`, `*=`, `/=`)
- Postfix increment and decrement (`++`, `--`)
- String literals, escape sequences, and concatenation
- Conditional execution using `suppose`, `ifnot`, and `otherwise`
- Comparison operators (`==`, `!=`, `<`, `>`, `<=`, `>=`)
- `whatis` and `whatis!` output statements
- Comparison expressions that can be printed or stored as integer truth values (`1` or `0`)
- Interactive REPL with `help()` and `exit()`
- Single-line and multiline comments
- Runtime and syntax error reporting
- VS Code language support with syntax highlighting and code suggestions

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

This builds the interpreter at `bin/superanandlang`.

### 3. Run a program

```bash
./bin/superanandlang test.sal
```

Run the interpreter interactively (REPL):

```bash
make repl
```

Inside the REPL, use `help()` to see the available commands and `exit()` to quit.

Run a different source file with Make:

```bash
make run TEST_FILE=sample.sal
```

## Language Guide

Every statement ends with a semicolon (`;`), except the REPL's `exit()` command. Conditional blocks use braces, and statements inside them still end with semicolons.

### Output

Use `whatis` to print strings, integers, floating-point values, arithmetic expressions, comparison expressions, or variable values.

```superanandlang
whatis "Hello, World!";
whatis 293;
whatis 220 - 10 + 5;
whatis 7.8;
whatis (10 > 5);
```

Comparison expressions produce an integer truth value: `1` when true and `0` when false. You can print these results directly.

Floating-point literals are displayed with exactly four decimal places:

```text
7.8000
```

Use `whatis!` when you want to print without adding a newline:

```superanandlang
whatis! "Enter your name: ";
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

You can also initialize an integer variable with a comparison expression:

```superanandlang
believe age = 20;
believe is_adult = (age >= 18);

whatis is_adult;
```

The comparison is stored as `1` when true or `0` when false. This is integer-based truth representation, not a separate Boolean variable type.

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

You can also append an integer variable or integer expression to a string:

```superanandlang
believe x = 20;

whatis "The value of x is: " + x;
whatis "Result: " + (10 + 20);
```

Supported escape sequences:

| Escape | Result |
| --- | --- |
| `\\n` | New line |
| `\\t` | Tab |
| `\\"` | Double quote |
| `\\\\` | Backslash |

### Input

Use `giveme` to read an integer into a variable that has already been declared:

```superanandlang
believe number;

whatis! "Enter a number: ";
giveme number;
whatis "You entered: " + number;
```

### Conditional Statements

Use `suppose` to run a block when a condition is true. Add `ifnot` for another condition, and `otherwise` for the fallback block.

```superanandlang
believe score = 75;

suppose (score >= 90) {
    whatis "Grade A";
}
ifnot (score >= 60) {
    whatis "You passed";
}
otherwise {
    whatis "Keep practising";
}
```

Conditions support these comparison operators:

| Operator | Meaning |
| --- | --- |
| `==` | Equal to |
| `!=` | Not equal to |
| `<` | Less than |
| `>` | Greater than |
| `<=` | Less than or equal to |
| `>=` | Greater than or equal to |

Conditions compare integer expressions. Comparison expressions can also be used in `whatis` and in variable initialization with `believe`; their results are represented as `1` (true) or `0` (false). Nested conditional blocks are supported. Logical operators such as `&&` and `||` are not currently supported.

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

This example combines variables, input, arithmetic, strings, and conditional statements:

```superanandlang
$$ A simple number checker

believe number;

whatis! "Enter a number: ";
giveme number;

suppose (number > 0) {
    whatis "The number is positive.";
}
ifnot (number == 0) {
    whatis "The number is negative.";
}
otherwise {
    whatis "The number is zero.";
}

whatis "You entered: " + number;

exit()
```

## VS Code Extension

The [`superanandlang-code`](superanandlang-code) extension provides language support for `.sal` files.

Extension features include:

- Syntax highlighting for SuperAnandLang keywords
- Highlighting for integer and floating-point literals
- String and escape-sequence highlighting
- Operator and comment highlighting
- Bracket matching and language configuration
- Keyword completion with short descriptions
- A snippet suggestion for a `suppose` conditional block

### Installation

The extension source is available in the `superanandlang-code` directory. To install it, package the extension as a VSIX using the VS Code Extension Manager (`vsce`), then install the generated file:

```bash
code --install-extension ./superanandlang-code-0.0.4.vsix
```

You can also open VS Code and use **Extensions → Install from VSIX...**, then select the generated VSIX file.

## Project Structure

```text
.
├── assets/                         # Images and project assets
├── bin/                            # Compiled interpreter
├── src/
│   ├── lexical.l                   # Flex lexer rules
│   ├── parser.y                    # Bison grammar and interpreter actions
│   ├── symbol.c                    # Symbol-table implementation
│   └── symbol.h                    # Symbol-table declarations
├── superanandlang-code/            # VS Code language extension
├── test.sal                        # Main example program
├── sample.sal                      # Small example program
├── Makefile                        # Build and run commands
└── LICENSE                         # MIT License
```

Generated parser files and the compiled executable are created during the build.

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

SuperAnandLang is an experimental language and is still under development. Current limitations include:

- Variables currently store integers only
- Floating-point values can be printed directly, but floating-point variables and arithmetic are not supported
- String literals can be concatenated for output, but string variables are not supported
- Boolean-like comparison results are represented as integers (`1` or `0`); there is no separate Boolean variable type
- Conditional expressions support comparisons, but not logical operators
- Loops are not implemented yet
- User-defined functions are not supported
- Arrays are not supported
- Static type checking is not implemented
- No intermediate representation or machine-code generation; expressions are evaluated by the interpreter

## Build Commands

| Command | Description |
| --- | --- |
| `make` | Build the interpreter at `bin/superanandlang` |
| `make run` | Build and run `test.sal` |
| `make run TEST_FILE=sample.sal` | Build and run a specific source file |
| `make repl` | Build and start the interactive REPL |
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
