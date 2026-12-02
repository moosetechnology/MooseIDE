"
I am a browser that displays an architectural map: the received entities as nested boxes (their children inside them), with the associations between them.

Accepted entities: a Moose object (one entity or a group).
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
- MiArchitecturalMapModel, my model, keeps the entities and computes the root nodes, children, tags and associations to show;
- MiArchitecturalMapVisualization (class-side #mapClass) draws the map.

Invariants:
- a received entity is turned into a MooseGroup before being given to the model;
- every reception redraws the map.

Main API:
- class side: #open, #newModel, #mapClass;
- #followEntities:, #canFollowEntity:, #runVisualization;
- #selectRelatedTo:.
"
Class {
	#name : 'MiArchitecturalMapBrowser',
	#superclass : 'MiAbstractVisualizationBrowser',
	#category : 'MooseIDE-ArchitecturalMap-Browser',
	#package : 'MooseIDE-ArchitecturalMap',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiArchitecturalMapBrowser class >> defaultPreferredExtent [

	^ 850 @ 520
]

{ #category : 'instance creation' }
MiArchitecturalMapBrowser class >> frontEndClass [
	"The browser class opened for an architectural map, chosen in the application (Roassal: me, by default)"

	^ self currentApplication architecturalMapBrowserClass ifNil: [ self ]
]

{ #category : 'accessing' }
MiArchitecturalMapBrowser class >> mapClass [

	^ MiArchitecturalMapVisualization
]

{ #category : 'world menu' }
MiArchitecturalMapBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiArchitecturalMapBrowser class >> menuItem [

	^ #MiArchitecturalMapBrowser
]

{ #category : 'world menu' }
MiArchitecturalMapBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 1
]

{ #category : 'instance creation' }
MiArchitecturalMapBrowser class >> newModel [

	^ MiArchitecturalMapModel new
]

{ #category : 'instance creation' }
MiArchitecturalMapBrowser class >> open [

	<script>
	self frontEndClass == self ifFalse: [ ^ self frontEndClass open ].
	^ super open
]

{ #category : 'instance creation' }
MiArchitecturalMapBrowser class >> openOnEntities: aCollection [

	self frontEndClass == self ifFalse: [ ^ self frontEndClass openOnEntities: aCollection ].
	^ super openOnEntities: aCollection
]

{ #category : 'specs' }
MiArchitecturalMapBrowser class >> title [

	^ 'Architectural map'
]

{ #category : 'layouts' }
MiArchitecturalMapBrowser >> availableMapLayouts [
	"The Roassal layouts my model offers. RSLayout withAllSubclasses reject: [ :c | c isAbstract ]
	But some of them require specific configuration that we cannot easily specify here so we choose a subset of the simplest ones"

	^ {
		  RSFlowLayout.
		  RSCircleLayout.
		  RSGridLayout.
		  RSTreeLayout.
		  MiForceBasedLayout }
]

{ #category : 'testing' }
MiArchitecturalMapBrowser >> canFollowEntity: aCollection [

	^ self isCollectionOfMooseObjects: aCollection
]

{ #category : 'testing' }
MiArchitecturalMapBrowser >> canReceiveEntity: anEntity [

	^ anEntity isMooseObject
]

{ #category : 'initialization' }
MiArchitecturalMapBrowser >> canvas [

	^ mainPresenter canvas
]

{ #category : 'layouts' }
MiArchitecturalMapBrowser >> defaultMapLayout [

	^ RSFlowLayout
]

{ #category : 'actions' }
MiArchitecturalMapBrowser >> doWithTimeout: aBlock [

	self application visualizationTimeout
		ifNil: [ aBlock value ]
		ifNotNil: [ :duration |
				aBlock
					valueWithin: self application visualizationTimeout asSeconds
					onTimeout: [
							Abort signal:
								'Process took longer than the configured time ('
								, duration asString , ' seconds)' ] ]
]

{ #category : 'actions' }
MiArchitecturalMapBrowser >> followEntities: anEntity [

	super followEntities: anEntity.

	self runVisualization
]

{ #category : 'actions' }
MiArchitecturalMapBrowser >> runVisualization [

	self doWithTimeout: [ mainPresenter run ]
]

{ #category : 'actions' }
MiArchitecturalMapBrowser >> selectRelatedTo: anEntity [ 

	mainPresenter selectRelatedTo: anEntity 
]

{ #category : 'initialization' }
MiArchitecturalMapBrowser >> setModelBeforeInitialization: aModel [

	super setModelBeforeInitialization: aModel.
	aModel browser: self
]

{ #category : 'accessing - private tests' }
MiArchitecturalMapBrowser >> visualization [
	^mainPresenter
]
