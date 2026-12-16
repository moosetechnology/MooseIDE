"
I am the abstract superclass of the MooseIDE browsers that draw a map with Bloc and Toplo (`MiBlVisualization`). I hold what they share: the Bloc space embedded in Spec, its Toplo theme, and drawing a new map each time the model changes, in the UI process of the space.

## Collaborators & Context
- Subclasses: `MiBlArchitecturalMapBrowser`, `MiBlButterflyMapBrowser`. Each is the Bloc version of a Roassal browser, on the same model and under the same name (`#browserName`, class side): the Bloc front-end (`MiBlocFrontEnd`, my `#specificFrontEndClass`) offers it instead.
- `SpBlSpaceInMorphPresenter` (`mapPresenter`): embeds the Bloc space of the map in Spec. I give the space a Toplo theme, light or dark like the Pharo theme (`#toploTheme`).
- The visualization (`view`, a `MiBlVisualization` subclass made by `#newVisualizationOn:`): I am its browser. It tells me the selected entities (`MiAbstractBrowser>>#selectedEntities:`, kept by my model), and the menu of a box asks me to inspect (`MiInspectorBrowser`) or propagate (on my buses) the entity of its node.
- `MiAbstractBrowser`: I am a MooseIDE browser (bus, follow / receive entities, selection in the model). My subclasses are in the Moose menu (`#isInMooseMenu`) when the Bloc front-end is in use.

## Assumptions & Invariants
- I am abstract (`#isAbstract`): subclasses define `#buildTree` and `#newVisualizationOn:`, and on the class side `#menuLabel` (the name of the Roassal version).
- The tree is built in the calling process (`#runVisualization`), but drawn in the Bloc UI process of the space (`#showTree:`, through `BlSpace>>#defer:`): Bloc elements must only be touched there.
- The theme is installed in the UI process too, before the first drawing (deferred blocks run in order, see `#initializePresenters`).
- Each run replaces the whole drawing: a new visualization replaces the children of the space root, and starts with nothing selected (the selection of the model is cleared).
- `view` is nil until the first drawing.

## Main API
- A subclass: `#buildTree` (the tree of the map, from the model), `#newVisualizationOn:` (the visualization for it).
- `#runVisualization`: rebuild and redraw the map from the model.
- `#inspectEntity:`, `#propagateEntity:`: for the menu of the boxes of the map.
- `#space`, `#view`: the Bloc space and the visualization shown.
"
Class {
	#name : 'MiBlAbstractMapBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'mapPresenter',
		'view'
	],
	#category : 'MooseIDE-Bloc-browsers',
	#package : 'MooseIDE-Bloc',
	#tag : 'browsers'
}

{ #category : 'testing' }
MiBlAbstractMapBrowser class >> isAbstract [

	^ self == MiBlAbstractMapBrowser
]

{ #category : 'world menu' }
MiBlAbstractMapBrowser class >> isInMooseMenu [

	^ true
]

{ #category : 'front-end' }
MiBlAbstractMapBrowser class >> specificFrontEndClass [

	^ MiBlocFrontEnd
]

{ #category : 'building' }
MiBlAbstractMapBrowser >> buildTree [
	"Answer the tree of the map, built from the model. Sent in the calling process, not in the UI process of the space (#runVisualization)"

	^ self subclassResponsibility
]

{ #category : 'actions' }
MiBlAbstractMapBrowser >> doubleClickOnEntity: anEntity [
	"Asked by a double click on a box of the map. Nothing by default: a map whose model has a double-click setting carries it out"
]

{ #category : 'initialization' }
MiBlAbstractMapBrowser >> initializePresenters [
	"The theme is given to the space in its own process (BlSpace>>#defer:): its pulse loop already runs, and installing the theme adds event handlers to the root that the loop may use at once (a focus event reached the skin state generator of the root before it knew its element: 'isEnabled sent to nil'). Deferred blocks run in order, so the theme is there before the map is drawn (#runVisualization defers too)"

	super initializePresenters.
	mapPresenter := self instantiate: SpBlSpaceInMorphPresenter.
	self space defer: [ self space toTheme: self toploTheme ].
	self layout: (SpBoxLayout newTopToBottom
			 add: mapPresenter;
			 yourself)
]

{ #category : 'actions' }
MiBlAbstractMapBrowser >> inspectEntity: anEntity [
	"Asked by the menu of a box of the map"

	MiInspectorBrowser inspect: anEntity
]

{ #category : 'building' }
MiBlAbstractMapBrowser >> newVisualizationOn: aTree [
	"Answer a new visualization (a MiBlVisualization subclass) of aTree. #showTree: then gives it its token source and its browser"

	^ self subclassResponsibility
]

{ #category : 'actions' }
MiBlAbstractMapBrowser >> propagateEntity: anEntity [
	"Asked by the menu of a box of the map: propagate anEntity on my buses, as the other maps do, without receiving it back. MooseObject>>#miPropagateOn: sends it as a collection, as the buses expect"

	self freezeDuring: [ anEntity miPropagateOn: self buses ]
]

{ #category : 'actions' }
MiBlAbstractMapBrowser >> runVisualization [
	"Build the tree from the model here (#buildTree), then show it in the UI process of the Bloc space: an element in an opened space must only be changed there (#defer:)"

	| tree |
	tree := self buildTree.
	self space defer: [ self showTree: tree ]
]

{ #category : 'building' }
MiBlAbstractMapBrowser >> showTree: aTree [
	"A new drawing of the map, in the UI process of the space: it replaces the whole previous one. Nothing is selected in it, so the selection of the model is cleared (MiAbstractBrowser>>#selectedEntities:)"

	| root |
	root := self space root.
	view := (self newVisualizationOn: aTree)
		        tokenSource: root;
		        browser: self;
		        yourself.
	self selectedEntities: #(  ).
	root removeChildren.
	root addChild: view viewport
]

{ #category : 'accessing' }
MiBlAbstractMapBrowser >> space [

	^ mapPresenter space
]

{ #category : 'styling' }
MiBlAbstractMapBrowser >> toploTheme [
	"A Toplo theme light or dark as the Pharo one"

	^ Smalltalk ui theme backgroundColor luminance < 0.5
		  ifTrue: [ ToRawDarkTheme new ]
		  ifFalse: [ ToRawTheme new ]
]

{ #category : 'accessing' }
MiBlAbstractMapBrowser >> view [
	"The MiBlArchiVisualization shown, nil before the first entities"

	^ view
]
