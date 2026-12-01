"
Shows a UML class diagram of the received entities.

Accepted entities: a TypeGroup, or entities using FamixTType.
Highlight: the received entities, if present.
Propagate: the entities selected in the diagram or, if none, all the displayed types.

Controls:
* Mouse over to highlight common inner boxes
* Mouse click to keep the highlight
* Right click over a box, to use the menu
* Right click over the view to use the general menu
* Command+click to use the last tag
* Mouse left to drag
* Arrow keys to move the visualization around
* Scroll bars to change the view position
* M to collapse or expand the window
* I to zoom in
* O to zoom out
* Mouse wheel to zoom in/out
* S to search entities by their name (several searches can be applied)
* R to clear all searches

Collaborators:
- MiUMLModel, my model, keeps the types, the selected one, and whether to show attributes and methods;
- MiUMLVisualization (class-side #mapClass) draws the diagram.

Invariants:
- receiving entities clears the selection;
- I do not tag entities.

Main API:
- class side: #open, #newModel, #mapClass;
- #followEntities:, #canFollowEntity:, #highlightEntity:, #selected:.
"
Class {
	#name : 'MiUMLBrowser',
	#superclass : 'MiAbstractVisualizationBrowser',
	#category : 'MooseIDE-Famix-UML',
	#package : 'MooseIDE-Famix',
	#tag : 'UML'
}

{ #category : 'accessing' }
MiUMLBrowser class >> mapClass [ 

	^MiUMLVisualization
]

{ #category : 'world menu' }
MiUMLBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiUMLBrowser class >> menuIconName [

	^ #mooseUml
]

{ #category : 'world menu' }
MiUMLBrowser class >> menuItem [

	^ #UMLVisualisationBrowser
]

{ #category : 'world menu' }
MiUMLBrowser class >> menuParent [

	^ self oldBrowserMenuRoot
]

{ #category : 'world menu' }
MiUMLBrowser class >> menuPriority [

	^ self menuOldBrowsersPriority + 2
]

{ #category : 'instance creation' }
MiUMLBrowser class >> newModel [

	^ MiUMLModel new
]

{ #category : 'instance creation' }
MiUMLBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiUMLBrowser class >> title [

	^ 'UML'
]

{ #category : 'testing' }
MiUMLBrowser >> canFollowEntity: aCollection [

	^ (self isCollectionOfMooseObjects: aCollection) and: [
		  aCollection asMooseSpecializedGroup isKindOf: FamixTypeGroup ]
]

{ #category : 'testing' }
MiUMLBrowser >> canTagEntities [

	^ false
]

{ #category : 'actions' }
MiUMLBrowser >> followEntities: aCollection [

	super followEntities: aCollection.
	specModel unselectAll.
	mainPresenter
		rootEntities: specModel entities;
		run
]

{ #category : 'highlighting' }
MiUMLBrowser >> highlightEntity: anEntity [

	mainPresenter highlightEntities: anEntity asCollection
]

{ #category : 'accessing' }
MiUMLBrowser >> selected: anEntity [

	specModel selectedEntities: { anEntity }
]
