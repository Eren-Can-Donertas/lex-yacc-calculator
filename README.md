# Calculator – Lex & Yacc

A simple calculator built using Lex and Yacc for the compiler design course.

## Compile

```bash
lex calculator.l
yacc -d calculator.y
gcc lex.yy.c y.tab.c -o calculator -lm
```

## Run

```bash
./calculator
```

Type an expression and press Enter. Ctrl+D to exit.

## Features

- Basic arithmetic: +, -, *, /
- Parentheses
- Floating point numbers (3.14, .5, 3.)
- Exponentiation: ^ and ** (right-associative)
- Unary minus: -5, -(2+3)
- Variables: x = 5
- Error handling for bad input and division by zero

## Example

```
3 + 5
= 8

2 ^ 3 ^ 2
= 512

(2 ^ 3) ^ 2
= 64

-2 ^ 2
= -4

5 / 0
error: division by zero
= 0

@
error: unknown character '@'

3 +
syntax error
```

## Testing

I tested the calculator interactively by typing expressions one by one and checking the output.

I also tested using a file:

```bash
./calculator < test.txt
```

The test file included normal expressions, edge cases like division by zero, invalid characters, incomplete expressions, and exponentiation with different groupings.
