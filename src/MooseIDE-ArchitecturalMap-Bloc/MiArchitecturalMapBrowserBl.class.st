"
I am a browser that displays an architectural map with Bloc and Toplo, as `MiArchitecturalMapBrowser` does with Roassal, on the same model (`MiArchitecturalMapModel`). I accept and follow collections of `MooseObject`s.

## Collaborators & Context
- `MiBlMapBrowser`: my superclass, for the Bloc space, its theme, drawing the map in the UI process of the space, and the actions of the menu of the boxes.
- `MiArchitecturalMapModel` (`specModel`): holds the entities and the settings. It calls me back (`#runVisualization` after a change of the settings) and asks me the layouts it can offer (`#availableMapLayouts`, `#defaultMapLayout`: `MiBlLayout` subclasses).
- `MiArchiBlTreeBuilder` turns the model into a tree of nodes (`#buildTree`), and `MiArchiBlVisualization` (`view`) draws it with the layout of the model (`#newVisualizationOn:`).
- I replace `MiArchitecturalMapBrowser` (`#replacedBrowserClass`): the architectural map entry opens me instead when the front-end of the application is the Bloc one (`MiBlocFrontEnd`):
	`MiApplication current frontEnd: MiBlocFrontEnd new`

## Assumptions & Invariants
- The selection is made in the map (`MiArchiBlVisualization`), which tells me (`#selectedEntities:`); the model keeps it, and `#miSelectedItem` answers it from the model (empty when nothing is selected, as in the Roassal map). Each new drawing of the map starts with nothing selected. `#selectRelatedTo:` does nothing yet.

## Main API
- `MiArchitecturalMapBrowserBl open`, or through the architectural map entry with the Bloc front-end.
- `#followEntities:`: show the map of a collection of entities.
- `#availableMapLayouts`, `#defaultMapLayout`: the layouts, for the model.
- The rest comes from `MiBlMapBrowser` (`#runVisualization`, `#space`, `#view`...).
"
Class {
	#name : 'MiArchitecturalMapBrowserBl',
	#superclass : 'MiBlMapBrowser',
	#category : 'MooseIDE-ArchitecturalMap-Bloc-browser',
	#package : 'MooseIDE-ArchitecturalMap-Bloc',
	#tag : 'browser'
}

{ #category : 'accessing' }
MiArchitecturalMapBrowserBl class >> defaultPreferredExtent [

	^ 850 @ 520
]

{ #category : 'world menu' }
MiArchitecturalMapBrowserBl class >> menuItem [

	^ #MiArchitecturalMapBrowserBl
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

{ #category : 'front-end' }
MiArchitecturalMapBrowserBl class >> replacedBrowserClass [

	^ MiArchitecturalMapBrowser
]

{ #category : 'specs' }
MiArchitecturalMapBrowserBl class >> title [

	^ 'Architectural map (Bloc)'
]

{ #category : 'layouts' }
MiArchitecturalMapBrowserBl >> availableMapLayouts [

	^ MiBlLayout availableLayouts
]

{ #category : 'building' }
MiArchitecturalMapBrowserBl >> buildTree [

	^ MiArchiBlTreeBuilder new
		  mapModel: specModel;
		  build;
		  yourself
]

{ #category : 'testing' }
MiArchitecturalMapBrowserBl >> canFollowEntity: aCollection [

	^ self isCollectionOfMooseObjects: aCollection
]

{ #category : 'layouts' }
MiArchitecturalMapBrowserBl >> defaultMapLayout [

	^ MiBlFlowLayout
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
