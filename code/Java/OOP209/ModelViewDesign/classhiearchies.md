# GUIs
- HBoxes and VBoxes can be nested within each other
- it does this using their parent class called "node"
- each attribute can be broken out into nested tags or a mixture of both
- some control properties cannot be configured using FXML attributes
    -
    - style is one of those ones. style attributes start with -fx-
    - spacing, padding are style attributes
    you can also use a css stylesheet

# Inheritance and Polymorphism
- solid arrow with unfilled triangular arrowhead points to the parent class un UML
- use "extends" to denote a parent class
- private means even child classes can't see the instance variable
    -
    - protected everybody in same class, subclass, and same package can see it.
    - child classes can still use getters and setters so you may still use private instance variables
- the super reference:
    -
    - "super" lets you call the parent reference
    - super.attribute = "stuff";
    - super(args1, args2, args3);
- you can use @Override tag to notify the compiler to check accurace (or in other words to override that method for that child class)
    -
    -provided that the method has the same signature
