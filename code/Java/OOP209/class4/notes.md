## Primitive Data Types
built into the language. They are not object types.
#### Numeric
###### all have sign bits
- int (4-bytes no decimal)
- float (4-bytes decimal (like scientific notation for binary))
- double (8-bytes decimal)
- short (2-bytes no decimal)
- long (8-bytes no decimal)
- byte (1-byte)
#### boolean (true/false)
#### char (1 unicode character)

## Objects
custom data types as classes
String name = "String"
or String name = new String("String")

## Factory Methods
To creat an object, you type "new", the class name (constructor name), and pass in arguments.
For complicated objects, a factory method can be used to make the work easier.
The approach to this is to create a non constructor method must be public and must be static.
Static variables do not need to have access to an object and therefore are the same for all objects.
A static method does not talk to any instance variables or interact with any data inside the class and this can be invoked without an object
