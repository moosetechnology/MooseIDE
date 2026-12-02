"
I am a butterfly map. I show the incoming and outgoing dependencies of a central entity, and allow to navigate through several levels of dependencies.

Accepted entities: a Moose entity, which becomes the central entity.
By default the entities on the left are the clients of the central entity, and the ones on the right are its providers. You can change these rules and customize the semantics of your butterfly map in its settings.
Highlight: the received entities, in the map.
Propagate: the entities selected in the map or, if none, the central entity.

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
- MiButterflyMapModel, my model, keeps the central entity and the queries computing the left and right entities;
- MiButterflyMapVisualization (class-side #mapClass) draws the map.

Invariants:
- only one central entity at a time: a new reception replaces it.

Main API:
- class side: #open, #newModel, #mapClass;
- #followEntities:, #canFollowEntity:, #run.
"
Class {
	#name : 'MiButterflyMapBrowser',
	#superclass : 'MiAbstractVisualizationBrowser',
	#category : 'MooseIDE-ButterflyMap-Browser',
	#package : 'MooseIDE-ButterflyMap',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiButterflyMapBrowser class >> defaultPreferredExtent [

	^ 850 @ 520
]

{ #category : 'instance creation' }
MiButterflyMapBrowser class >> frontEndClass [
	"The browser class opened for a butterfly map, chosen in the application (Roassal: me, by default)"

	^ self currentApplication butterflyMapBrowserClass ifNil: [ self ]
]

{ #category : 'accessing' }
MiButterflyMapBrowser class >> mapClass [

	^ MiButterflyMapVisualization
]

{ #category : 'world menu' }
MiButterflyMapBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiButterflyMapBrowser class >> menuIconName [

	^ #mooseButterfly
]

{ #category : 'world menu' }
MiButterflyMapBrowser class >> menuItem [

	^ #ButterflyMapBrowser
]

{ #category : 'world menu' }
MiButterflyMapBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 2
]

{ #category : 'instance creation' }
MiButterflyMapBrowser class >> newModel [

	^ MiButterflyMapModel new
]

{ #category : 'instance creation' }
MiButterflyMapBrowser class >> open [

	<script>
	self frontEndClass == self ifFalse: [ ^ self frontEndClass open ].
	^ super open
]

{ #category : 'instance creation' }
MiButterflyMapBrowser class >> openOnEntities: aCollection [

	self frontEndClass == self ifFalse: [ ^ self frontEndClass openOnEntities: aCollection ].
	^ super openOnEntities: aCollection
]

{ #category : 'specs' }
MiButterflyMapBrowser class >> title [

	^ 'Butterfly map'
]

{ #category : 'testing' }
MiButterflyMapBrowser >> canFollowEntity: someEntities [
	"I show one entity: anyOne of the received collection"

	^ (self isCollectionOfMooseObjects: someEntities) and: [
		  (someEntities isMooseObject and: [ someEntities isMooseModel ]) not and: [
			  someEntities isNotEmpty and: [ someEntities anyOne isMooseEntity ] ] ]
]

{ #category : 'brokerage' }
MiButterflyMapBrowser >> itemsFor: aClass [

	^ self application itemsFor: aClass
]

{ #category : 'running' }
MiButterflyMapBrowser >> run [
	self deprecated: 'Use runVisualization method instead' transformWith: '`@receiver run' -> '`@receiver runVisualization'.
	self runVisualization 
]

{ #category : 'accessing' }
MiButterflyMapBrowser >> visualization [

	^ mainPresenter
]
