object serialization is being able to save and load objects

basic storage of primitaves is simple

sometimes you need to store an objects state to a file so it can be restored later

object serialization is the proces of converting an objects state to a sequence of bytes/characters

deserialization reverses serialization

point class:
    int x, y
    string serialize:
        return x + "," + y
    point deserialize(string data):
        point pt = point
        pt.x = integer.parseint data
        pt.y = integer.parseint data

serialization gets complex when
- object contains collection
- object references other objects
- object is part of an object graph
- inheritance is in the equation

Desicn choices

file format

- Json (stands for Java Script Object Notation)
you can use a serialization library
commonly used with REST API's

- CSV
also tools to use this

- XML
largely been replaced by JSON
HTML is a subset of XML that has already defined the tags
FXML is a subset that has already defined the tags
very picky; any misstyped letter will make the whole thing not work

Where do we put serialization code?

serialization library gives built in support
