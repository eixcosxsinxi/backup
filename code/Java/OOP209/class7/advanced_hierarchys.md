# The Object Class
- The parent of all classes
    ## methods inherited
    - getClass()
    - toString()
    - equals()
# Abstract Classes
- 
    public abstract class Product
    {
        // class contents
    }
    - An abstract class represents a generic concept
    - an abstract class cannot be instantiated
    - an abstract class often contains abstract methods
        - all interfaces are abstract classes
    - can have instance variables and methods too
    Ex:
    abstract class ClothesItem {
        public void iron() {
            sout("ironed");
        }
        public void wash() {
            sout("washed");
        }
        public abstract void fold();

        public static void main(String[] args) {
            ClothesItem clothes = new ClothesItem(); // error: can't be instantiated because ClothesItem is abstract

            ClothesItem jacket = new Jacket(); 
        }
    }

    class Jacket extends ClothesItem {
        @Override
        public void fold() {
            // override the abstract method
        }
    }
    - you can have final methods that cannot be overridden
        - because of this, abstract and final are in conflict with each other. you cannot have an abstract final method or an abstract static method
        - you can also make a class final so no one can inherit from it. No final classes can be abstract classes
# VBox
because VBox contains children (each box or component within it), you can access and modify them with VBox.getChildren(). this returns the list of all children to that VBox

# Casting
sometimes the compiler does not know what type an object is, so you may need to cast it to the correct type

One example of inheritance is Exception
All exceptions are inherited from Exception, so it is possible to catch all exceptions with
try {
    // stuff
} catch (Exception e) {
    // stuff
}

# Dynamic Binding
- when calling methods, the selection of which method to call is deferred to runtime
    - at runtime the type of the object determines which method is invoked
- this feature is called "polymorphism" or "dynamic binding"
- Herein lies the true power of Object-Oriented Programming
- this allows for creating new classes that didn't exist in the same form but its code can still be called in the abstract way as long as it is implemented propely with proper overrides and such

# enumerated type
a class with a fixed set of possible values:
days of the week, months of the year, etc.

enum Season {winter, spring, summer, fall};
