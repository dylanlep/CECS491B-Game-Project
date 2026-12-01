/// LANGUAGE LEVEL DATA: mirrored concepts with native syntax.
/// C snippets belong inside main() with #include <stdio.h>.
/// C++ snippets belong inside main() with #include <iostream> and <string>.
/// Field meanings are listed at the top of scr_python_levels.

/// scr_c_levels()
/// Beginner code snippets. Each @ is a blank, answers are checked by text.
function scr_c_levels() {
    return [
        {
            "title": "SAY HELLO",
            "goal": "Print Hello, world! with printf.",
            "mode": "fill",
            "lines": [
                [
                    "@",
                    "(",
                    "@",
                    ");"
                ]
            ],
            "answer": [
                "printf",
                "\"Hello, world!\""
            ],
            "blocks": [
                "printf",
                "\"Hello, world!\""
            ],
            "output": "Hello, world!",
            "concept": {
                "title": "OUTPUT",
                "idea": "`Output` is information a program displays. Text inside quotes is a `string`.",
                "tip": "printf( ) is a `function`. Each `statement` ends with ;",
                "example": "printf(\"Hi there\");",
                "output": "Hi there"
            },
            "hints": [
                "A command's name comes first, right before its opening (.",
                "Inside the ( ) goes whatever printf should show.",
                "Text in quotes is called a string. Which block is the string?"
            ]
        },
        {
            "title": "NAME A VALUE",
            "goal": "Store \"Ada\" in name, then print it.",
            "mode": "fill",
            "lines": [
                [
                    "char ",
                    "@",
                    "[] = \"Ada\";"
                ],
                [
                    "printf(\"%s\", ",
                    "@",
                    ");"
                ]
            ],
            "answer": [
                "name",
                "name"
            ],
            "blocks": [
                "name",
                "name",
                "Name",
                "\"name\""
            ],
            "output": "Ada",
            "concept": {
                "title": "VARIABLES",
                "idea": "A `variable` is a named spot in memory that holds a value. Storing a value in it is `assignment`.",
                "tip": "char name[] `declares` a text variable.",
                "example": "char pet[] = \"Max\";\nprintf(\"%s\", pet);",
                "output": "Max"
            },
            "hints": [
                "A variable's name has no quotes. Quotes make text, not a name.",
                "C cares about capital letters: name and Name are two different variables.",
                "printf puts the variable's text where %s is. Use the exact name you created."
            ]
        },
        {
            "title": "MAKE Z = 1",
            "goal": "Make the program print 1. Use the numbers 2 and 3.",
            "mode": "fill",
            "lines": [
                [
                    "int x = ",
                    "@",
                    ";"
                ],
                [
                    "int y = ",
                    "@",
                    ";"
                ],
                [
                    "int z = x ",
                    "@",
                    " y;"
                ],
                [
                    "printf(\"%d\", z);"
                ]
            ],
            "answer": [
                "3",
                "2",
                "-"
            ],
            "blocks": [
                "2",
                "3",
                "+",
                "-"
            ],
            "output": "1",
            "concept": {
                "title": "EXPRESSIONS",
                "idea": "An `expression` combines values and `operators` to produce a new value, like a + b.",
                "tip": "int is the integer type: whole numbers only.",
                "example": "int a = 5;\nint b = 4;\nprintf(\"%d\", a + b);",
                "output": "9"
            },
            "hints": [
                "Try it in your head first: does adding 2 and 3 give 1? Does subtracting them?",
                "2 + 3 and 3 + 2 are both 5, so adding won't work. You need to subtract.",
                "Order matters when you subtract: 2 - 3 is -1, but 3 - 2 is 1. Which number should x be?"
            ]
        },
        {
            "title": "STORE A NUMBER",
            "goal": "Store the number 12 in age.",
            "mode": "fill",
            "lines": [
                [
                    "int age = ",
                    "@",
                    ";"
                ],
                [
                    "printf(\"%d\", age);"
                ]
            ],
            "answer": [
                "12"
            ],
            "blocks": [
                "12",
                "\"12\""
            ],
            "output": "12",
            "concept": {
                "title": "DATA TYPES",
                "idea": "Every value has a `data type`. An `integer` is a whole number and a `string` is text.",
                "tip": "An int variable holds integers, not strings.",
                "example": "int score = 7;\nprintf(\"%d\", score + 1);",
                "output": "8"
            },
            "hints": [
                "age was made with int. What kind of value does an int hold?",
                "Quotes turn digits into text. \"12\" is text, and text can't go in an int.",
                "To store a whole number, leave the quotes off."
            ]
        },
        {
            "title": "BUILD A MESSAGE",
            "goal": "Print the message Age: 12",
            "mode": "fill",
            "lines": [
                [
                    "int age = 12;"
                ],
                [
                    "printf(\"Age: %d\", ",
                    "@",
                    ");"
                ]
            ],
            "answer": [
                "age"
            ],
            "blocks": [
                "age",
                "\"age\""
            ],
            "output": "Age: 12",
            "concept": {
                "title": "FORMAT SPECIFIERS",
                "idea": "A `format specifier` is a placeholder in a string that printf fills with a value.",
                "tip": "%d is for integers and %s is for strings.",
                "example": "int n = 3;\nprintf(\"Lives %d\", n);",
                "output": "Lives 3"
            },
            "hints": [
                "%d needs a number to fill its spot. Where does that number come from?",
                "A string in quotes isn't a number. \"age\" is just the letters a-g-e.",
                "Give printf the variable that holds 12, with no quotes."
            ]
        },
        {
            "title": "MULTIPLY",
            "goal": "Make the program print 6.",
            "mode": "fill",
            "lines": [
                [
                    "printf(\"%d\", 2 ",
                    "@",
                    " 3);"
                ]
            ],
            "answer": [
                "*"
            ],
            "blocks": [
                "*",
                "+"
            ],
            "output": "6",
            "concept": {
                "title": "ARITHMETIC OPERATORS",
                "idea": "`Arithmetic operators` do math on `operands`: the values on each side of the operator.",
                "tip": "+ add  - subtract  * multiply  / divide",
                "example": "printf(\"%d\", 4 * 5);",
                "output": "20"
            },
            "hints": [
                "What does 2 + 3 make? Is that the number you need?",
                "6 is 2 groups of 3. Which kind of math is that?",
                "In code, times isn't written as x. Look for the symbol that means multiply."
            ]
        },
        {
            "title": "COMPARE VALUES",
            "goal": "Make the program print 1, which means true.",
            "mode": "fill",
            "lines": [
                [
                    "printf(\"%d\", 3 ",
                    "@",
                    " 3);"
                ]
            ],
            "answer": [
                "=="
            ],
            "blocks": [
                "==",
                "!="
            ],
            "output": "1",
            "concept": {
                "title": "COMPARISONS",
                "idea": "A `comparison operator` checks two values and returns a `boolean`: true or false.",
                "tip": "== equal, != not equal. C uses 1 for true, 0 for false.",
                "example": "printf(\"%d\", 5 == 2);",
                "output": "0"
            },
            "hints": [
                "In C, a comparison gives 1 when it's true and 0 when it's false.",
                "Is 3 equal to 3? Is 3 different from 3? Which one is true?",
                "Remember: one = stores a value, but two == compare values."
            ]
        },
        {
            "title": "YOUR FIRST IF",
            "goal": "Print Hi! only when age is 12.",
            "mode": "fill",
            "lines": [
                [
                    "int age = 12;"
                ],
                [
                    "@",
                    " (age == 12) {"
                ],
                [
                    "    printf(\"Hi!\");"
                ],
                [
                    "}"
                ]
            ],
            "answer": [
                "if"
            ],
            "blocks": [
                "if",
                "else"
            ],
            "output": "Hi!",
            "concept": {
                "title": "CONDITIONALS",
                "idea": "An `if statement` runs its `code block` only when its `condition` is true.",
                "tip": "The block is the code inside the braces { }.",
                "example": "int x = 5;\nif (x > 2) {\n    printf(\"Big\");\n}",
                "output": "Big"
            },
            "hints": [
                "This line asks a question: is age equal to 12? Which word starts a question in code?",
                "else never has a condition, but this line has one in ( ): age == 12.",
                "Read it out loud: \"___ age is 12, print Hi!\" Which block fits the sentence?"
            ]
        },
        {
            "title": "ADD AN ELSE",
            "goal": "Print No when the if condition is false.",
            "mode": "fill",
            "lines": [
                [
                    "if (2 == 3) { printf(\"Yes\"); }"
                ],
                [
                    "@",
                    " { printf(\"No\"); }"
                ]
            ],
            "answer": [
                "else"
            ],
            "blocks": [
                "else",
                "if"
            ],
            "output": "No",
            "concept": {
                "title": "IF / ELSE",
                "idea": "The `else branch` runs when the if condition is false.",
                "tip": "else { } takes no condition.",
                "example": "if (1 > 5) {\n  printf(\"Big\");\n} else {\n  printf(\"Small\");\n}",
                "output": "Small"
            },
            "hints": [
                "Is 2 equal to 3? So does the first printf run?",
                "You need the word for \"otherwise\", the path taken when the condition is false.",
                "A new if would need its own condition in ( ), and this line doesn't have one."
            ]
        },
        {
            "title": "CHECK AN AGE",
            "goal": "Print Adult when age is 18 or more.",
            "mode": "fill",
            "lines": [
                [
                    "int age = 18;"
                ],
                [
                    "if (age ",
                    "@",
                    " 18) {"
                ],
                [
                    "    printf(\"Adult\");"
                ],
                [
                    "}"
                ]
            ],
            "answer": [
                ">="
            ],
            "blocks": [
                ">=",
                "<"
            ],
            "output": "Adult",
            "concept": {
                "title": "RELATIONAL OPERATORS",
                "idea": "`Relational operators` compare sizes. >= means greater than or equal to.",
                "tip": "<  >  <=  >=  each return 1 (true) or 0 (false).",
                "example": "printf(\"%d\", 7 >= 7);",
                "output": "1"
            },
            "hints": [
                "age is exactly 18. Is 18 less than 18?",
                "The goal says 18 or more, and that includes 18 itself.",
                "You need an operator that is true when age is bigger than 18 or equal to it."
            ]
        }
    ];
}

/// scr_cpp_levels()
/// Beginner code snippets. Each @ is a blank, answers are checked by text.
function scr_cpp_levels() {
    return [
        {
            "title": "SAY HELLO",
            "goal": "Print Hello, world! with std::cout.",
            "mode": "fill",
            "lines": [
                [
                    "@",
                    " << ",
                    "@",
                    ";"
                ]
            ],
            "answer": [
                "std::cout",
                "\"Hello, world!\""
            ],
            "blocks": [
                "std::cout",
                "\"Hello, world!\""
            ],
            "output": "Hello, world!",
            "concept": {
                "title": "OUTPUT",
                "idea": "`Output` is information a program displays. Text inside quotes is a `string`.",
                "tip": "std::cout is the output `stream`. << sends data into it.",
                "example": "std::cout << \"Hi there\";",
                "output": "Hi there"
            },
            "hints": [
                "Output in C++ flows into std::cout. What goes on the left of the <<?",
                "<< works like an arrow, pushing the value on its right into cout.",
                "Text in quotes is called a string. That's what gets pushed to the screen."
            ]
        },
        {
            "title": "NAME A VALUE",
            "goal": "Store \"Ada\" in name, then print it.",
            "mode": "fill",
            "lines": [
                [
                    "std::string ",
                    "@",
                    " = \"Ada\";"
                ],
                [
                    "std::cout << ",
                    "@",
                    ";"
                ]
            ],
            "answer": [
                "name",
                "name"
            ],
            "blocks": [
                "name",
                "name",
                "Name",
                "\"name\""
            ],
            "output": "Ada",
            "concept": {
                "title": "VARIABLES",
                "idea": "A `variable` is a named spot in memory that holds a value. Storing a value in it is `assignment`.",
                "tip": "std::string name `declares` a text variable.",
                "example": "std::string pet = \"Max\";\nstd::cout << pet;",
                "output": "Max"
            },
            "hints": [
                "A variable's name has no quotes. Quotes make text, not a name.",
                "C++ cares about capital letters: name and Name are two different variables.",
                "To show what a variable holds, use the exact name you created."
            ]
        },
        {
            "title": "MAKE Z = 1",
            "goal": "Make the program print 1. Use the numbers 2 and 3.",
            "mode": "fill",
            "lines": [
                [
                    "int x = ",
                    "@",
                    ";"
                ],
                [
                    "int y = ",
                    "@",
                    ";"
                ],
                [
                    "int z = x ",
                    "@",
                    " y;"
                ],
                [
                    "std::cout << z;"
                ]
            ],
            "answer": [
                "3",
                "2",
                "-"
            ],
            "blocks": [
                "2",
                "3",
                "+",
                "-"
            ],
            "output": "1",
            "concept": {
                "title": "EXPRESSIONS",
                "idea": "An `expression` combines values and `operators` to produce a new value, like a + b.",
                "tip": "int is the integer type: whole numbers only.",
                "example": "int a = 5;\nint b = 4;\nstd::cout << a + b;",
                "output": "9"
            },
            "hints": [
                "Try it in your head first: does adding 2 and 3 give 1? Does subtracting them?",
                "2 + 3 and 3 + 2 are both 5, so adding won't work. You need to subtract.",
                "Order matters when you subtract: 2 - 3 is -1, but 3 - 2 is 1. Which number should x be?"
            ]
        },
        {
            "title": "STORE A NUMBER",
            "goal": "Store the number 12 in age.",
            "mode": "fill",
            "lines": [
                [
                    "int age = ",
                    "@",
                    ";"
                ],
                [
                    "std::cout << age;"
                ]
            ],
            "answer": [
                "12"
            ],
            "blocks": [
                "12",
                "\"12\""
            ],
            "output": "12",
            "concept": {
                "title": "DATA TYPES",
                "idea": "Every value has a `data type`. An `integer` is a whole number and a `string` is text.",
                "tip": "An int variable holds integers, not strings.",
                "example": "int score = 7;\nstd::cout << score + 1;",
                "output": "8"
            },
            "hints": [
                "age was made with int. What kind of value does an int hold?",
                "Quotes turn digits into text. \"12\" is text, and text can't go in an int.",
                "To store a whole number, leave the quotes off."
            ]
        },
        {
            "title": "BUILD A MESSAGE",
            "goal": "Print the message Age: 12",
            "mode": "fill",
            "lines": [
                [
                    "int age = 12;"
                ],
                [
                    "std::cout << \"Age: \" << ",
                    "@",
                    ";"
                ]
            ],
            "answer": [
                "age"
            ],
            "blocks": [
                "age",
                "\"age\""
            ],
            "output": "Age: 12",
            "concept": {
                "title": "CHAINING OUTPUT",
                "idea": "The `insertion operator` << can be chained to output several values in a row.",
                "tip": "Strings print as written. Variables print their value.",
                "example": "int n = 3;\nstd::cout << \"HP \" << n;",
                "output": "HP 3"
            },
            "hints": [
                "The text \"Age: \" is already sent. Now cout needs the value 12.",
                "\"age\" in quotes is just the word age, so you'd see Age: age.",
                "Send the variable itself, with no quotes, and cout shows its value."
            ]
        },
        {
            "title": "MULTIPLY",
            "goal": "Make the program print 6.",
            "mode": "fill",
            "lines": [
                [
                    "std::cout << 2 ",
                    "@",
                    " 3;"
                ]
            ],
            "answer": [
                "*"
            ],
            "blocks": [
                "*",
                "+"
            ],
            "output": "6",
            "concept": {
                "title": "ARITHMETIC OPERATORS",
                "idea": "`Arithmetic operators` do math on `operands`: the values on each side of the operator.",
                "tip": "+ add  - subtract  * multiply  / divide",
                "example": "std::cout << 4 * 5;",
                "output": "20"
            },
            "hints": [
                "What does 2 + 3 make? Is that the number you need?",
                "6 is 2 groups of 3. Which kind of math is that?",
                "In code, times isn't written as x. Look for the symbol that means multiply."
            ]
        },
        {
            "title": "COMPARE VALUES",
            "goal": "Make the program print 1, which means true.",
            "mode": "fill",
            "lines": [
                [
                    "std::cout << (3 ",
                    "@",
                    " 3);"
                ]
            ],
            "answer": [
                "=="
            ],
            "blocks": [
                "==",
                "!="
            ],
            "output": "1",
            "concept": {
                "title": "COMPARISONS",
                "idea": "A `comparison operator` checks two values and returns a `boolean`: true or false.",
                "tip": "== equal, != not equal. cout shows 1 for true, 0 for false.",
                "example": "std::cout << (5 == 2);",
                "output": "0"
            },
            "hints": [
                "In C++, a comparison gives 1 when it's true and 0 when it's false.",
                "Is 3 equal to 3? Is 3 different from 3? Which one is true?",
                "Remember: one = stores a value, but two == compare values."
            ]
        },
        {
            "title": "YOUR FIRST IF",
            "goal": "Print Hi! only when age is 12.",
            "mode": "fill",
            "lines": [
                [
                    "int age = 12;"
                ],
                [
                    "@",
                    " (age == 12) {"
                ],
                [
                    "    std::cout << \"Hi!\";"
                ],
                [
                    "}"
                ]
            ],
            "answer": [
                "if"
            ],
            "blocks": [
                "if",
                "else"
            ],
            "output": "Hi!",
            "concept": {
                "title": "CONDITIONALS",
                "idea": "An `if statement` runs its `code block` only when its `condition` is true.",
                "tip": "The block is the code inside the braces { }.",
                "example": "int x = 5;\nif (x > 2) {\n  std::cout << \"Big\";\n}",
                "output": "Big"
            },
            "hints": [
                "This line asks a question: is age equal to 12? Which word starts a question in code?",
                "else never has a condition, but this line has one in ( ): age == 12.",
                "Read it out loud: \"___ age is 12, print Hi!\" Which block fits the sentence?"
            ]
        },
        {
            "title": "ADD AN ELSE",
            "goal": "Print No when the if condition is false.",
            "mode": "fill",
            "lines": [
                [
                    "if (2 == 3) { std::cout << \"Yes\"; }"
                ],
                [
                    "@",
                    " { std::cout << \"No\"; }"
                ]
            ],
            "answer": [
                "else"
            ],
            "blocks": [
                "else",
                "if"
            ],
            "output": "No",
            "concept": {
                "title": "IF / ELSE",
                "idea": "The `else branch` runs when the if condition is false.",
                "tip": "else { } takes no condition.",
                "example": "if (1 > 5) {\n  std::cout << \"Big\";\n} else {\n  std::cout << \"Small\";\n}",
                "output": "Small"
            },
            "hints": [
                "Is 2 equal to 3? So does the first cout run?",
                "You need the word for \"otherwise\", the path taken when the condition is false.",
                "A new if would need its own condition in ( ), and this line doesn't have one."
            ]
        },
        {
            "title": "CHECK AN AGE",
            "goal": "Print Adult when age is 18 or more.",
            "mode": "fill",
            "lines": [
                [
                    "int age = 18;"
                ],
                [
                    "if (age ",
                    "@",
                    " 18) {"
                ],
                [
                    "    std::cout << \"Adult\";"
                ],
                [
                    "}"
                ]
            ],
            "answer": [
                ">="
            ],
            "blocks": [
                ">=",
                "<"
            ],
            "output": "Adult",
            "concept": {
                "title": "RELATIONAL OPERATORS",
                "idea": "`Relational operators` compare sizes. >= means greater than or equal to.",
                "tip": "<  >  <=  >=  each return 1 (true) or 0 (false).",
                "example": "std::cout << (7 >= 7);",
                "output": "1"
            },
            "hints": [
                "age is exactly 18. Is 18 less than 18?",
                "The goal says 18 or more, and that includes 18 itself.",
                "You need an operator that is true when age is bigger than 18 or equal to it."
            ]
        }
    ];
}
