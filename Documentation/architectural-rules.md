# Architectural rules for MooseIDE

## Browsers and Models

1. all browser classes have a corresponding model class
2. all browser classes inherit from MiAbstractBrowser
3. all models classes inherit from MiAbstractModel
4. when the browser receives new entities (#followEntity:) it should pass them to the model
5. the model keeps the entities displayed by the model
6. the model keeps the entities currently selected in the browser
7. the browser inform the model of any changes in the selected entities
8. all tool must be able to receive a collection of entities from the buses
9. all tool must be able to propagate a collection of entities on the buses
10. the Inspect, Propagate and Tag actions work on the selected entities; if there are none, they default back to all the received entities
