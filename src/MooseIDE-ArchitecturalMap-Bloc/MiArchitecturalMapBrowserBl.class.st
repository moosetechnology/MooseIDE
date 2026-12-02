"
I am a browser that displays an architectural map with Bloc and Toplo, as `MiArchitecturalMapBrowser` does with Roassal, on the same model (`MiArchitecturalMapModel`). I accept and follow collections of `MooseObject`s.

## Collaborators & Context
- `MiArchitecturalMapModel` (`specModel`): holds the entities and the settings. It calls me back (`#runVisualization` after a change of the settings) and asks me the layouts it can offer (`#availableMapLayouts`, `#defaultMapLayout`: `MiArchiBlLayout` subclasses).
- `MiArchiBlTreeBuilder` turns the model into a tree of nodes, and `MiArchiBlVisualization` (`view`) draws it. I am its browser: the menu of a box asks me to inspect (`MiInspectorBrowser`) or propagate (on my buses) the entity of its node.
- `SpBlSpaceInMorphPresenter` (`mapPresenter`): embeds the Bloc space of the map in Spec. I give the space a Toplo theme, light or dark like the Pharo theme (`#toploTheme`).
- `MiAbstractBrowser`: I am a MooseIDE browser (bus, follow / receive entities). I am not in the world menu: the architectural map entry opens me instead of `MiArchitecturalMapBrowser` when the application says so (`MiArchitecturalMapBrowser class>>#frontEndClass`):
	`MiApplication current architecturalMapBrowserClass: MiArchitecturalMapBrowserBl`

## Assumptions & Invariants
- The tree is built in the calling process (`#runVisualization`), but drawn in the Bloc UI process of the space (`#showTree:`, through `BlSpace>>#defer:`): Bloc elements must only be touched there.
- Each run replaces the whole drawing: a new `MiArchiBlVisualization` is made and replaces the children of the space root.
- `view` is nil until the first entities are shown.
- The selection is made in the map (`MiArchiBlVisualization`), which tells me (`#selectedEntities:`); the model keeps it, and `#miSelectedItem` answers it from the model (empty when nothing is selected, as in the Roassal map). Each new drawing of the map starts with nothing selected. `#selectRelatedTo:` does nothing yet.

## Main API
- `MiArchitecturalMapBrowserBl open`, or through the architectural map entry once chosen in the application.
- `#followEntities:`: show the map of a collection of entities.
- `#runVisualization`: rebuild and redraw the map from the model.
- `#availableMapLayouts`, `#defaultMapLayout`: the layouts, for the model.
- `#inspectEntity:`, `#propagateEntity:`: for the menu of the boxes of the map.
- `#space`, `#view`: the Bloc space and the visualization shown.
"
Class {
	#name : 'MiArchitecturalMapBrowserBl',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'mapPresenter',
		'view'
	],
	#category : 'MooseIDE-ArchitecturalMap-Bloc-browser',
	#package : 'MooseIDE-ArchitecturalMap-Bloc',
	#tag : 'browser'
}

{ #category : 'menu' }
MiArchitecturalMapBrowserBl class >> buildItemInMenu: aMenuGroupPresenter action: aBlock [
	"Not listed with the other browsers: the entry of the architectural map opens me when the application says so (MiArchitecturalMapBrowser class>>frontEndClass)"

	^ nil
]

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

{ #category : 'specs' }
MiArchitecturalMapBrowserBl class >> title [

	^ 'Architectural map (Bloc)'
]

{ #category : 'layouts' }
MiArchitecturalMapBrowserBl >> availableMapLayouts [

	^ MiArchiBlLayout availableLayouts
]

{ #category : 'testing' }
MiArchitecturalMapBrowserBl >> canFollowEntity: aCollection [

	^ self isCollectionOfMooseObjects: aCollection
]

{ #category : 'layouts' }
MiArchitecturalMapBrowserBl >> defaultMapLayout [

	^ MiArchiBlFlowLayout
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> followEntities: aCollection [

	super followEntities: aCollection.
	self runVisualization
]

{ #category : 'initialization' }
MiArchitecturalMapBrowserBl >> initializePresenters [
	"The theme is given to the space in its own process (BlSpace>>#defer:): its pulse loop already runs, and installing the theme adds event handlers to the root that the loop may use at once (a focus event reached the skin state generator of the root before it knew its element: 'isEnabled sent to nil'). Deferred blocks run in order, so the theme is there before the map is drawn (#runVisualization defers too)"

	super initializePresenters.
	mapPresenter := self instantiate: SpBlSpaceInMorphPresenter.
	self space defer: [ self space toTheme: self toploTheme ].
	self layout: (SpBoxLayout newTopToBottom
			 add: mapPresenter;
			 yourself)
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> inspectEntity: anEntity [
	"Asked by the menu of a box of the map"

	MiInspectorBrowser inspect: anEntity
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> propagateEntity: anEntity [
	"Asked by the menu of a box of the map: propagate anEntity on my buses, as the other maps do, without receiving it back. MooseObject>>#miPropagateOn: sends it as a collection, as the buses expect"

	self freezeDuring: [ anEntity miPropagateOn: self buses ]
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> runVisualization [
	"Build the tree from the model here, then show it in the UI process of the Bloc space: an element in an opened space must only be changed there (#defer:)"

	| tree |
	tree := MiArchiBlTreeBuilder new
		        mapModel: specModel;
		        build;
		        yourself.
	self space defer: [ self showTree: tree ]
]

{ #category : 'actions' }
MiArchitecturalMapBrowserBl >> selectRelatedTo: anEntity [
	"Not yet: the map only displays"

	
]

{ #category : 'building' }
MiArchitecturalMapBrowserBl >> showTree: aTree [
	"A new drawing of the map: nothing is selected in it, so nothing is in the model either"

	| root |
	root := self space root.
	view := MiArchiBlVisualization new
		        tree: aTree;
		        layoutClass: specModel layout;
		        tokenSource: root;
		        browser: self;
		        yourself.
	specModel selectedEntities: #(  ).
	root removeChildren.
	root addChild: view viewport
]

{ #category : 'accessing' }
MiArchitecturalMapBrowserBl >> space [

	^ mapPresenter space
]

{ #category : 'styling' }
MiArchitecturalMapBrowserBl >> toploTheme [
	"A Toplo theme light or dark as the Pharo one"

	^ Smalltalk ui theme backgroundColor luminance < 0.5
		  ifTrue: [ ToRawDarkTheme new ]
		  ifFalse: [ ToRawTheme new ]
]

{ #category : 'accessing' }
MiArchitecturalMapBrowserBl >> view [
	"The MiArchiBlVisualization shown, nil before the first entities"

	^ view
]
