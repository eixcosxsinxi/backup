## Passing Methods as Parameters
Registering event handlers with dynamic controls and model objects
Want to search a list for an empty string.

int findEmpty(List<String> list)
{
    int i = 0;
    while (i < list.size())
    {
        if (list.get(i).length() == 0)
            return i;
        ++i;
    }
    return -1;
}

Instead, find the first one with a capital letter,
find the first one with all letters, find all sorts of other things.

we want a reusable find()
lets us to find an arbitrary condition

int findEmpty(List<String> list, ??? condition)
{
    int i = 0;
    while (i < list.size())
    {
        if (condition)
            return i;
        ++i;
    }
    return -1;
}

This is called defining a predicate
- a predicate is a method that tests a value to see if it meets a condition

define an interface with a single method

interface MyPredicate {
    boolean test(String value);
}

class MyProg {
    public static void main(String[] args) {
        ArrayList<String> words = new ArrayList<>();
        words.add("Hello");
        words.add("lowercase");
        words.add("123");
        words.add("");
        // with the below interface and two methods (isEmpty and startsCap), you can do
        int num = find(words, App::isEmpty);
        int num2 = find(words, App::startsCap);
        // another thing to do so you don't have to define the method, you can write it in the find() call
        int num3 = find(words, s -> Character.isDigit(s.charAt(0)));
        // s -> ... is called an anonymous method used only for that line.
    }

    public static int find(ArrayList<String> strings, MyPredicate p) {
        int i = 0;
        while (i < strings.size()) {
            if (p.test(strings.get(i))) {
                return i;
            }
            i++;
        }
        return -1;
    }
    public static boolean isEmpty(String s) {
        return s.isEmpty();
    }
    public static boolean startsCap(String s) {
        return s != null && Character.isUpperCase(s.charAt(0));
    }
}

interface MyPredicate {
    public boolean test(String s);
}

Functional interface is an interface that defines exactly one method
they are used to pass code to methods

many uses:
    event handling/callbacks
    passing code to a method
    functional programming

## Anonoumous meghods

int pos = find(myList, (String value) -> { return value.length() == 0; })

Lambda Expression Notation
( formal parameters ) -> { statement list }
They can be used to provide the value for any parameter in a method call whose type is a functional interface

Example:

// functional interface
interface A {
    public int sum(int a, int b);
}

//function that uses the functional interface
void print(int x, int y, A a){
    int s = a.sum(x, y);
}

// function that calls it
main()
    print(3, 5, (int a, int b) -> a * b);
// it is leagal to omit the lambda's parameter types
// print(3, 5, (a, b) -> a*b);
// if there is a single parameter, you can drop the parentheses
// if there is only a single line for the method, you can drop the braces
// if all that is in there is a return, you can drop the return as well.
// so method(4, (int a) -> {return a+1}); can turn to method(4, a -> a+1);

the formal parameter types of the lambda expressin must match the parameters of the method in the functional interface
to write a lambda expression
1. copy the parameters of the method in the functional interface into the lambda expression
2. write a body for the lambda

// This is all a stand in for C "function pointers."
// In C++, you have "function objects." (can lead to some wacky stuff like the parentheses operator)
// In Java, you have a "functional interface" and thus the lambda expression
// This is all to pass a method as a parameter into another method.

## Generic Functional Interfaces

Class ArrayList<E> where E is the type. It is called the Generic or in C++ it is called the template

when you type ArrayList<Integer> list = new ...



removeIf(Predicate<? super E> filter)

Predicate<T> {
    ...
}
