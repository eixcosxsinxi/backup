# Dependency Injection

pass an object that other objects are dependent on to the other object.

For instance, Car is dependent on engine but engine should be a private variable.

you could make your start method need an engine object to write: method start(Engine eng){}

that way you can do Car.start(Engine());

This allows for better testing

Changes to the UI should not affect the model or logic

dependency injection provides the model with a way to interact with our UI without letting the UI dictate the behavior of the model

you can provide the dependencies as internal variables, via dependency injection, or using the Singleton pattern.

when managing dependiencies,
    consider how to properly test
    consider which units should affect which

IO shold not change the Model.


