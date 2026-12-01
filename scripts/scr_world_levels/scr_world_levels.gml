/// LANGUAGE LEVEL DATA: mirrored concepts with native syntax.
/// C snippets belong inside main() with #include <stdio.h>.
/// C++ snippets belong inside main() with #include <iostream> and <string>.
/// scr_c_levels()
/// Beginner code snippets. Each @ is a blank, answers are checked by text.
function scr_c_levels() {
    return [
    {
        "title": "SAY HELLO",
        "hint": "printf shows text. Text goes in quotes.",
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
        "output": "Hello, world!"
    },
    {
        "title": "NAME A VALUE",
        "hint": "A variable names a value. Use the same name.",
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
        "output": "Ada"
    },
    {
        "title": "MAKE Z = 1",
        "hint": "Use 2 and 3 for x and y. Choose + or -.",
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
        "output": "1"
    },
    {
        "title": "STORE A NUMBER",
        "hint": "Set age to the number 12. int stores whole numbers.",
        "mode": "fill",
        "lines": [
            [
                "int age = ",
                "@",
                ";"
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
        "hint": "%d puts the value of age into the message.",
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
        "output": "Age: 12"
    },
    {
        "title": "MULTIPLY",
        "hint": "Make 6. The * symbol multiplies.",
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
        "output": "6"
    },
    {
        "title": "COMPARE VALUES",
        "hint": "Use == to check equality. 1 means true.",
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
        "output": "1"
    },
    {
        "title": "YOUR FIRST IF",
        "hint": "Use if to run code when a condition is true.",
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
        "output": "Hi!"
    },
    {
        "title": "ADD AN ELSE",
        "hint": "else runs when the if condition is false.",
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
        "output": "No"
    },
    {
        "title": "CHECK AN AGE",
        "hint": "Use >= to check if age is at least 18.",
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
        "output": "Adult"
    }
];
}

/// scr_cpp_levels()
/// Beginner code snippets. Each @ is a blank, answers are checked by text.
function scr_cpp_levels() {
    return [
    {
        "title": "SAY HELLO",
        "hint": "std::cout shows text. Text goes in quotes.",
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
        "output": "Hello, world!"
    },
    {
        "title": "NAME A VALUE",
        "hint": "A variable names a value. Use the same name.",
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
        "output": "Ada"
    },
    {
        "title": "MAKE Z = 1",
        "hint": "Use 2 and 3 for x and y. Choose + or -.",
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
        "output": "1"
    },
    {
        "title": "STORE A NUMBER",
        "hint": "Set age to the number 12. int stores whole numbers.",
        "mode": "fill",
        "lines": [
            [
                "int age = ",
                "@",
                ";"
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
        "hint": "Use age to show its value after the text.",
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
        "output": "Age: 12"
    },
    {
        "title": "MULTIPLY",
        "hint": "Make 6. The * symbol multiplies.",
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
        "output": "6"
    },
    {
        "title": "COMPARE VALUES",
        "hint": "Use == to check equality. 1 means true.",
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
        "output": "1"
    },
    {
        "title": "YOUR FIRST IF",
        "hint": "Use if to run code when a condition is true.",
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
        "output": "Hi!"
    },
    {
        "title": "ADD AN ELSE",
        "hint": "else runs when the if condition is false.",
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
        "output": "No"
    },
    {
        "title": "CHECK AN AGE",
        "hint": "Use >= to check if age is at least 18.",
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
        "output": "Adult"
    }
];
}
