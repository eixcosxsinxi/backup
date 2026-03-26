Three parts of unit test method

Setup Objects needed for test using @BeforeAll or @BeforeEach
If there is cleanup after tests, use @AfterEach or @AfterAll
Invoke ccode to be tested
Verify results

Test all branches at least once

long is 8 bytes long and int is 4 bytes long

Tests that Expect Exceptions

Code Under Test:
public int add(int num) {
    if (condition) {
        throw new Exception("with message");
    }
}

Unit Test:
public class Test {
    @Test
    public void testException() {
        var calc = new calculator(2000000000000);
        Exception e;
        e = assertThrows (IllegalArgumentException.class, () -> calc.add(200000000000000));
    }
}

Test Everything You Can:
Test:
- normal input
- barely valid input
- barely invalid input

Test Logic, not I/O or GUI, changes to private variables are hard to test

Seperate logic from interaction
"Dependency injection" - will learn later

TDD results in better code faster even though it feels slower

I/O redirection:
redirect out with ">" so ./arun > out.txt
redirect to in with "|" so cat in.txt | ./arun
can do both at same time like cat in.txt | ./arun > out.txt

In Java, data/methods inside a class can be visible or invisible based on specifications or "visibility modifiers".
- any data inside classes are typically marked private.
- service methods are marked public.
- helper methods are marked private.
- all methods must specify return type.
- final modifier defines constants. This prevents changes.
- protected modifier comes later.
- members with no visibility modifier have default visibility and can be referenced by any class in the same package.
- package is a folder in Java. package name; goes at the top of all package classes
- getters and setters allow for access to privates.
