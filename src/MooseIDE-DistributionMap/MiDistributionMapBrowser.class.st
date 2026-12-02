"
I am a browser that displays a distribution map: how a property (shown by colors, using tags) is distributed over the children of the received entities.

Accepted entities: a collection of Moose entities, preferably all of the same kind. An empty collection is accepted (entities can be propagated later). #canFollowEntity: never interacts with the user; the model asks for a confirmation (through #askConfirmation: of the browser) before receiving entities of different kinds, or too many entities, as the algorithm is in O(n^2). If the user declines, the previous entities are kept.
Highlight: the received entities, in the map.
Propagate: the entities selected in the map or, if none, all the displayed entities.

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
- MiDistributionMapModel, my model, keeps the entities, the children query and the tags used to color the children;
- MiDistributionMapVisualization (class-side #mapClass) draws the map.

Invariants:
- receiving entities reinitializes the settings of the model and redraws the map.

Main API:
- class side: #open, #newModel, #mapClass;
- #followEntities:, #canFollowEntity:, #runVisualization;
- #addDynamicTags:, #availableQueries, #askConfirmation: (asks the user, for my model).
"
Class {
	#name : 'MiDistributionMapBrowser',
	#superclass : 'MiAbstractVisualizationBrowser',
	#category : 'MooseIDE-DistributionMap',
	#package : 'MooseIDE-DistributionMap'
}

{ #category : 'accessing' }
MiDistributionMapBrowser class >> defaultPreferredExtent [

	^ 850 @ 520
]

{ #category : 'accessing' }
MiDistributionMapBrowser class >> mapClass [

	^ MiDistributionMapVisualization
]

{ #category : 'world menu' }
MiDistributionMapBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiDistributionMapBrowser class >> menuItem [

	^ #DMBrowser
]

{ #category : 'world menu' }
MiDistributionMapBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 5
]

{ #category : 'instance creation' }
MiDistributionMapBrowser class >> newModel [

	^ MiDistributionMapModel new
]

{ #category : 'instance creation' }
MiDistributionMapBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiDistributionMapBrowser class >> title [

	^ 'Distribution map'
]

{ #category : 'adding' }
MiDistributionMapBrowser >> addDynamicTags: aCollection [

	aCollection do: [ :dt | self specModel addDynamicTag: dt ].
	"settings refreshTagList"
]

{ #category : 'actions' }
MiDistributionMapBrowser >> askConfirmation: aString [
	"Asks the user to confirm aString, answers a Boolean. Used by my model, which has no GUI action"

	^ UIManager default confirm: aString
]

{ #category : 'actions' }
MiDistributionMapBrowser >> availableQueries [

	^ (self application itemsFor: FQAbstractQuery) asOrderedCollection 
		  select: [ :q | q isValid ]
]

{ #category : 'window control' }
MiDistributionMapBrowser >> browserClosed [

	super browserClosed.
	application unregisterConsumer: self
]

{ #category : 'testing' }
MiDistributionMapBrowser >> canFollowEntity: aCollection [
	"Only tells whether aCollection can be followed, without interacting with the user (the bus asks every open browser). The empty collection is accepted: this allows to open on it and to propagate entities later. Large or mixed collections are checked by my model when it receives them"

	^ aCollection isCollection
]

{ #category : 'testing' }
MiDistributionMapBrowser >> canReceiveEntity: anEntity [

	^ anEntity isMooseObject
]

{ #category : 'initialization' }
MiDistributionMapBrowser >> canvas [

	^ mainPresenter canvas
]

{ #category : 'actions' }
MiDistributionMapBrowser >> followEntities: aCollection [

	super followEntities: aCollection.
	specModel initializeSettings.
	self runVisualization
]

{ #category : 'initialization' }
MiDistributionMapBrowser >> visualization [

	^ mainPresenter
]
