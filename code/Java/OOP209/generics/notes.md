# Generics

class Fraction<T>
    T num, denom;
    public T get/setNum/Denom();
        return num;

Generics work for methods, classes, and even interfaces
methods can have generic return types, and generic parameters

public <T> return_type method(T name) {
    // do stuff with T
}

## Making Generics More Useful
public static <T> T greater(T first, T second) {
    // have a problem: Obj does not have a compare to method

    ... can only implement generics that implement comparable
}

// This allows you to restrict what generic you can take.

public <T extends Comparable<T>> T greater(T first, T second) { // it is extends here even though Comparable is an interface and would usually use implements
    if (first.compareTo(second) > 0)
        return first;
    return second;
}

List<? extends Somthing> list

"?" is used instead of "T" if you never use the generic "T"
