/// scr_python_levels()
/// Beginner code snippets. Each @ is a blank, answers are checked by text.
/// Level fields:
///   title   - shown as "LEVEL n: TITLE"
///   goal    - one line under the title saying what the program should do (not how)
///   mode    - "reorder" (put every block in order) or "fill" (fill the @ blanks)
///   lines   - code lines; each "@" is a blank, everything else is fixed text
///   answer  - the block text that belongs in each blank, in order (checked by text)
///   blocks  - the blocks in the bank (answers plus distractors)
///   output  - what the finished program prints (shown on the Level Complete screen)
///   concept - the concept card shown the first time the level is opened:
///             { title, idea (concept in CS terms), tip (how it looks in code), example, output };
///             wrap vocabulary terms in `backticks` to highlight them
///   hints   - three hints, from a gentle nudge to a strong one, that teach the idea
///             without naming which block goes where
function scr_python_levels() {
    return [
        {
            "title": "SAY HELLO",
            "goal": "Put the blocks in order to print Hello, world!",
            "mode": "reorder",
            "lines": [
                [
                    "@",
                    "@",
                    "@",
                    "@"
                ]
            ],
            "answer": [
                "print",
                "(",
                "\"Hello, world!\"",
                ")"
            ],
            "blocks": [
                "print",
                "(",
                "\"Hello, world!\"",
                ")"
            ],
            "output": "Hello, world!",
            "concept": {
                "title": "OUTPUT",
                "idea": "`Output` is information a program displays. Text inside quotes is a `string`.",
                "tip": "print( ) is a `function`. The value in ( ) is its `argument`.",
                "example": "print(\"Hi there\")",
                "output": "Hi there"
            },
            "hints": [
                "Every command starts with its name. Which block is the name of the command that shows text?",
                "Right after a command's name comes an opening (. The closing ) always comes last.",
                "What belongs between ( and )? The text you want print to show on the screen."
            ]
        },
        {
            "title": "NAME A VALUE",
            "goal": "Store \"Ada\" in a variable, then print it.",
            "mode": "fill",
            "lines": [
                [
                    "@",
                    " = ",
                    "\"Ada\""
                ],
                [
                    "print(",
                    "@",
                    ")"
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
                "tip": "= is the `assignment operator`: name = value",
                "example": "pet = \"Max\"\nprint(pet)",
                "output": "Max"
            },
            "hints": [
                "A variable's name has no quotes. Quotes make text, not a name.",
                "Python cares about capital letters: name and Name are two different variables.",
                "To print what a variable holds, use the exact same name you stored it in."
            ]
        },
        {
            "title": "MAKE Z = 1",
            "goal": "Make the program print 1. Use the numbers 2 and 3.",
            "mode": "fill",
            "lines": [
                [
                    "x = ",
                    "@"
                ],
                [
                    "y = ",
                    "@"
                ],
                [
                    "z = x ",
                    "@",
                    " y"
                ],
                [
                    "print(z)"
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
                "tip": "With -, order matters: a - b is not b - a.",
                "example": "a = 5\nb = 4\nprint(a + b)",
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
                    "age = ",
                    "@"
                ],
                [
                    "print(age)"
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
                "tip": "12 is an int. \"12\" in quotes is a str (string).",
                "example": "score = 7\nprint(score + 1)",
                "output": "8"
            },
            "hints": [
                "Is age something you might do math with, like adding 1 on a birthday?",
                "Quotes turn anything into text, even digits. \"12\" is text, not a number.",
                "To store a real number, leave the quotes off."
            ]
        },
        {
            "title": "BUILD A MESSAGE",
            "goal": "Print the message Age: 12",
            "mode": "fill",
            "lines": [
                [
                    "age = 12"
                ],
                [
                    "print(\"Age: \" + ",
                    "@",
                    ")"
                ]
            ],
            "answer": [
                "str(age)"
            ],
            "blocks": [
                "str(age)",
                "age",
                "\"age\"",
                "int(age)"
            ],
            "output": "Age: 12",
            "concept": {
                "title": "CONCATENATION",
                "idea": "`Concatenation` joins strings into one. Both values must be strings to join them.",
                "tip": "str( ) does `type conversion`: number to string.",
                "example": "lives = 3\ntext = str(lives)\nprint(\"Lives \" + text)",
                "output": "Lives 3"
            },
            "hints": [
                "\"Age: \" is text. Can + join text to a plain number like 12? Python says no.",
                "Putting age in quotes gives the word age, not its value. You'd see Age: age.",
                "You need a block that turns age's number into text. int() does the opposite."
            ]
        },
        {
            "title": "MULTIPLY",
            "goal": "Make the program print 6.",
            "mode": "fill",
            "lines": [
                [
                    "print(2 ",
                    "@",
                    " 3)"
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
                "example": "print(4 * 5)",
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
            "goal": "Make the program print True.",
            "mode": "fill",
            "lines": [
                [
                    "print(3 ",
                    "@",
                    " 3)"
                ]
            ],
            "answer": [
                "=="
            ],
            "blocks": [
                "==",
                "!="
            ],
            "output": "True",
            "concept": {
                "title": "COMPARISONS",
                "idea": "A `comparison operator` checks two values and returns a `boolean`: true or false.",
                "tip": "== equal, != not equal. Python prints True or False.",
                "example": "print(5 == 2)\nprint(5 != 2)",
                "output": "False\nTrue"
            },
            "hints": [
                "A comparison answers a yes-or-no question with True or False.",
                "Is 3 equal to 3? Is 3 different from 3? Which question has the answer True?",
                "Remember: one = stores a value, but two == compare values."
            ]
        },
        {
            "title": "YOUR FIRST IF",
            "goal": "Print Hi! only when age is 12.",
            "mode": "fill",
            "lines": [
                [
                    "age = 12"
                ],
                [
                    "@",
                    " age == 12:"
                ],
                [
                    "    print(\"Hi!\")"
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
                "tip": "The block is the `indented` code after the colon.",
                "example": "x = 5\nif x > 2:\n    print(\"Big\")",
                "output": "Big"
            },
            "hints": [
                "This line asks a question: is age equal to 12? Which word starts a question in code?",
                "else never has a condition after it, but this line has one: age == 12.",
                "Read it out loud: \"___ age is 12, print Hi!\" Which block fits the sentence?"
            ]
        },
        {
            "title": "ADD AN ELSE",
            "goal": "Print No when the if condition is False.",
            "mode": "fill",
            "lines": [
                [
                    "if 2 == 3:"
                ],
                [
                    "    print(\"Yes\")"
                ],
                [
                    "@",
                    ":"
                ],
                [
                    "    print(\"No\")"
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
                "tip": "else: takes no condition.",
                "example": "if 1 > 5:\n    print(\"Big\")\nelse:\n    print(\"Small\")",
                "output": "Small"
            },
            "hints": [
                "Is 2 equal to 3? So does the first print run?",
                "You need the word for \"otherwise\", the path taken when the condition is False.",
                "A new if would need its own condition, and this line doesn't have one."
            ]
        },
        {
            "title": "CHECK AN AGE",
            "goal": "Print Adult when age is 18 or more.",
            "mode": "fill",
            "lines": [
                [
                    "age = 18"
                ],
                [
                    "if age ",
                    "@",
                    " 18:"
                ],
                [
                    "    print(\"Adult\")"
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
                "tip": "<  >  <=  >=  each return a boolean.",
                "example": "print(7 >= 7)\nprint(7 < 7)",
                "output": "True\nFalse"
            },
            "hints": [
                "age is exactly 18. Is 18 less than 18?",
                "The goal says 18 or more, and that includes 18 itself.",
                "You need an operator that is True when age is bigger than 18 or equal to it."
            ]
        }
    ];
}
