Using lambdas and methods that receive method parameters can
- shorten programs
- reduce duplicate code
this is called functional programming

it encourages the use of anonymous functions to 
- reduce hand-coded loops
- increase code reuse
- therefore reduce bugs

lambdas don't work well with locals
but can if they are declared "final"

# Stream Operations
(IOStreams are Streams)

all Java collections provide a .stream() method that enables you to search and summarize data using functional techniques
many return another stream meaning that they can be strung together

example:

names is a list of names

var s = names.stream();
s.filter(// can pass a predicate lambda expression)
names = s.sorted();
stream() has a forEach() that also can pass a predicate lambda so that you can go through each item and do something
