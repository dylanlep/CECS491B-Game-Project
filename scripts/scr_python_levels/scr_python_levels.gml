/// scr_python_levels()
/// Beginner code snippets. Each @ is a blank, answers are checked by text.
function scr_python_levels() {
    return [
    {
        "title": "SAY HELLO",
        "hint": "print shows text on screen. Text goes in quotes.",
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
        ]
    },
    {
        "title": "NAME A VALUE",
        "hint": "A variable names a value. print(name) shows the value.",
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
        ]
    },
    {
        "title": "MAKE Z = 1",
        "hint": "Use 2 and 3 for x and y. Choose + or -.",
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
        "output": "1"
    },
    {
        "title": "STORE A NUMBER",
        "hint": "Set age to the number 12. Quotes turn it into text.",
        "mode": "fill",
        "lines": [
            [
                "age = ",
                "@"
            ]
        ],
        "answer": [
            "12"
        ],
        "blocks": [
            "12",
            "\"12\""
        ]
    },
    {
        "title": "BUILD A MESSAGE",
        "hint": "Use str() to turn a number into text before joining it.",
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
        "output": "Age: 12"
    },
    {
        "title": "MULTIPLY",
        "hint": "Make 6. The * symbol multiplies.",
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
        "output": "6"
    },
    {
        "title": "COMPARE VALUES",
        "hint": "Use == to check if two values are equal.",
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
        "output": "True"
    },
    {
        "title": "YOUR FIRST IF",
        "hint": "Use if to run code when a condition is true.",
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
        "output": "Hi!"
    },
    {
        "title": "ADD AN ELSE",
        "hint": "else runs when the if condition is false.",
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
        "output": "No"
    },
    {
        "title": "CHECK AN AGE",
        "hint": "Use >= to check if age is at least 18.",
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
        "output": "Adult"
    }
];
}
