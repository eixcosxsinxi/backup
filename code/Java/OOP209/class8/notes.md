# enumerated types
emum Season {winter, spring, summer, fall};
you can use enumerated types for singletons
once a type is defined, it is like a primiive data type:
Season time;
it can be assigned a falue:
time = Season.fall
Internaly, each value of an enumerated type is stored as an integer, called its ordinal value.
the ordinal method returns the ordinal value while the name returns the object
you can add methods and instance variables to each object created by the enum list of objects
# 2D arrays are just arrays of arrays
Row Major (rows first than colums)

# Varying Lengths
ragged arrays or jagged matrices.
Flavor[][] table = new Flavor[10][];
table[0] = new Flavor[5];
table[1] = new Flavor[7];
...

# Varying number of parameters
- suppose we wanted to create a method that processed a different amont of data on each invocation (different number of parameters)
- like the average method that you don't know how many numbers will be passed in
public double average(int ... list) {
    // java will automaticaly create a list out of list.
}

# Math class
it lets you do math stuff.
all Math methods are static
