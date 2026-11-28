"
I am a browser that displays a distribution map: how a property (shown by colors, using tags) is distributed over the children of the received entities.

Accepted entities: a collection of Moose entities, preferably all of the same kind. An empty collection is accepted (entities can be propagated later). A confirmation is asked before receiving entities of different kinds, or too many entities, as the algorithm is in O(n^2).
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
- #followEntity:, #canFollowEntity:, #runVisualization;
- #addDynamicTags:, #availableQueries.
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

	| uniqType confirm |
	aCollection isCollection ifFalse: [ ^ false ].

	"for example, this allows to open on an empty collection
	 (to propagate entities later)"
	aCollection ifEmpty: [ ^ true ].

	aCollection size > self specModel tooManyEntities ifTrue: [
			confirm := UIManager default confirm:
				           'DistributionMap uses an algorithm in O^2.
Propagating many entities to it will result in lengthy computation.
Are you sure you want to continue ?'.
			confirm ifFalse: [ ^ false ] ].

	uniqType := aCollection anyOne class.
	(aCollection allSatisfy: [ :e | e class = uniqType ]) ifFalse: [
			confirm := UIManager default confirm:
				           'DistributionMap is intend to work on _one_ kind of entity (and their direct ''children'').
You are propagating several different kinds of entities.
Are you sure you want to continue ?
(That might result in unecessary lengthy computation)'.
			confirm ifFalse: [ ^ false ] ].

	^ true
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
MiDistributionMapBrowser >> followEntity: anEntity [

	super followEntity: anEntity.
	specModel
		entities: anEntity asMooseGroup;
		initializeSettings.
	self runVisualization
]

{ #category : 'initialization' }
MiDistributionMapBrowser >> visualization [

	^ mainPresenter
]
