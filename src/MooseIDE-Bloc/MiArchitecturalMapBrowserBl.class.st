"
I am a browser that displays an architectural map with Bloc and Toplo, as `MiArchitecturalMapBrowser` does with Roassal, on the same model (`MiArchitecturalMapModel`). I accept and follow collections of `MooseObject`s.
Accepted entities: a Moose object (one entity or a group).

## Collaborators & Context
- `MiBlAbstractMapBrowser`: my superclass, for the Bloc space, its theme, drawing the map in the UI process of the space, and the actions of the menu of the boxes.
- `MiArchitecturalMapModel` (`specModel`): holds the entities and the settings. It calls me back (`#runVisualization` after a change of the settings) and asks me the layouts it can offer (`#availableMapLayouts`, `#defaultMapLayout`: `MiBlAbstractLayout` subclasses).
- `MiArchiBlTreeBuilder` turns the model into a tree of nodes (`#buildTree`), and `MiArchiBlVisualization` (`view`) draws it with the layout of the model (`#newVisualizationOn:`).
- I am a browser of the Bloc front-end (`MiBlocFrontEnd`), under the name of the Roassal map (`#menuLabel`, hence `#browserName`): with that front-end, the Moose menu offers me:
	`MiApplication current frontEnd: MiBlocFrontEnd new`

## Assumptions & Invariants
- The selection is made in the map (`MiArchiBlVisualization`), which tells me (`#selectedEntities:`); the model keeps it, and `#miSelectedEntities` answers it from the model (empty when nothing is selected, as in the Roassal map). Each new drawing of the map starts with nothing selected. `#selectRelatedTo:` does nothing yet.
- A double click on a box runs the double-click action of the settings on its entity (`#doubleClickOnEntity:`, `#availableDoubleClickActions`: inspect or propagate).

## Main API
- `MiArchitecturalMapBrowserBl open`, or through the architectural map entry with the Bloc front-end.
- `#followEntities:`: show the map of a collection of entities.
- `#availableMapLayouts`, `#defaultMapLayout`: the layouts, for the model.
- The rest comes from `MiBlAbstractMapBrowser` (`#runVisualization`, `#space`, `#view`...).
"
Class {
	#name : 'MiArchitecturalMapBrowserBl',
	#superclass : 'MiBlAbstractMapBrowser',
	#category : 'MooseIDE-Bloc-ArchitecturalMap',
	#package : 'MooseIDE-Bloc',
	#tag : 'ArchitecturalMap'
}

{ #category : 'accessing' }
MiArchitecturalMapBrowserBl class >> defaultPreferredExtent [

	^ 850 @ 520
]

{ #category : 'world menu' }
MiArchitecturalMapBrowserBl class >> menuItem [

	^ #MiArchitecturalMapBrowserBl
]

{ #category : 'world menu' }
MiArchitecturalMapBrowserBl class >> menuLabel [
	"The name of the Roassal version (#browserName): the Bloc front-end offers me in its place"

	^ 'Architectural map'
]

{ #category : 'world menu' }
MiArchitecturalMapBrowserBl class >> menuPriority [

	^ self menuVisualizationToolsPriority + 1
]

{ #category : 'instance creation' }
MiArchitecturalMapBrowserBl class >> newModel [

	^ MiArchitecturalMapModel new
]

{ #category : 'instance creation' }
MiArchitecturalMapBrowserBl class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiArchitecturalMapBrowserBl class >> title [

	^ 'Architectural map (Bloc)'
]

{ #category : 'layouts' }
MiArchitecturalMapBrowserBl >> availableDoubleClickActions [
	"What a double click on a box of the map can do (MiArchitecturalMapModel>>#availableDoubleClickActions): inspect or propagate the entity of the box, which is the context of the command (#doubleClickOnEntity:). Plain commands, so that the settings can be saved"

	^ {
		  MiInspectShapeCommand new.
		  MiPropagateShapeCommand new }
]

{ #category : 'layouts' }
MiArchitecturalMapBrowserBl >> availableMapLayouts [

	^ MiBlAbstractLayout availableLayouts
]

{ #category : 'building' }
MiArchitecturalMapBrowserBl >> buildTree [

	^ MiArchiBlTreeBuilder new
		  mapModel: specModel;
		  build;
		  yourself
]

{ #category : 'testing' }
MiArchitecturalMapBrowserBl >> canFollowEntities: entities [

	^ self isCollectionOfMooseObjects: entities
]

{ #category : 'layouts' }
MiArchitecturalMapBrowserBl >> defaultMapLayout [

	^ MiBlFlowLayout
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> doubleClickOnEntity: anEntity [
	"Asked by a double click on a box of the map: the model runs the double-click action of its settings on anEntity (MiArchitecturalMapModel>>#doubleClickActOn:)"

	specModel doubleClickActOn: anEntity
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> followEntities: aCollection [

	super followEntities: aCollection.
	self runVisualization
]

{ #category : 'building' }
MiArchitecturalMapBrowserBl >> newVisualizationOn: aTree [

	^ MiArchiBlVisualization new
		  tree: aTree;
		  layoutClass: specModel layout;
		  yourself
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> selectRelatedTo: anEntity [
	"Not yet: the map only displays"

	
]
