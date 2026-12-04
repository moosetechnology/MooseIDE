"
This browser shows the dependencies between ""container entities"" (e.g. methods) and ""used entities"" (e.g. attributes), and allows to mark entities with tags. Use the settings to configure it.

Accepted entities: a collection of entities (but not a Moose model), the container entities.
Highlight: the received entities, in the map.
Propagate: the entities selected in the map or, if none, the container entities.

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
- MiCoUsageMapModel, my model, keeps the container entities, builds the boxes of the map and handles tagging;
- MiCoUsageMapVisualization (class-side #mapClass) draws the map. It is registered in the application as consumer of FamixTag and FamixTagAssociation, and producer of FamixTagAssociation, so that tag changes made elsewhere update the map.

Invariants:
- unlike other visualization browsers, the visualization is created on the model (#initializePresenters);
- received entities are passed to the model by super (#entities:), which then asks me to run the visualization.

Main API:
- class side: #open, #newModel, #mapClass;
- #followEntities:, #canFollowEntity:, #refresh, #update.
"
Class {
	#name : 'MiCoUsageMapBrowser',
	#superclass : 'MiAbstractVisualizationBrowser',
	#category : 'MooseIDE-Roassal-CoUsageMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'CoUsageMap'
}

{ #category : 'accessing' }
MiCoUsageMapBrowser class >> defaultPreferredExtent [

	^ 900 @ 700
]

{ #category : 'accessing' }
MiCoUsageMapBrowser class >> mapClass [ 

	^MiCoUsageMapVisualization
]

{ #category : 'world menu' }
MiCoUsageMapBrowser class >> menuItem [

	^ #FilesBrowser
]

{ #category : 'world menu' }
MiCoUsageMapBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 3
]

{ #category : 'instance creation' }
MiCoUsageMapBrowser class >> newModel [
	^MiCoUsageMapModel new
]

{ #category : 'instance creation' }
MiCoUsageMapBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiCoUsageMapBrowser class >> title [

	^ 'Co Usage Map'
]

{ #category : 'window control' }
MiCoUsageMapBrowser >> browserClosed [

	super browserClosed.
	application unregisterConsumer: mainPresenter.
	application unregisterProducer: mainPresenter
]

{ #category : 'testing' }
MiCoUsageMapBrowser >> canFollowEntity: aCollection [
	"The received entities are the containers of the map; a whole Moose model is not followed"

	^ (self isCollectionOfMooseObjects: aCollection) and: [
		  (aCollection isMooseObject and: [ aCollection isMooseModel ]) not ]
]

{ #category : 'testing' }
MiCoUsageMapBrowser >> hasSettings [ 
	^ true
]

{ #category : 'initialization' }
MiCoUsageMapBrowser >> initializePresenters [

	mainPresenter := self instantiate: self class mapClass on: specModel.

	self flag: 'this should be in MiCoUsageMapVisualization'.
	application registerConsumer: mainPresenter for: FamixTag.
	application registerConsumer: mainPresenter for: FamixTagAssociation.
	application registerProducer: mainPresenter for: FamixTagAssociation
]

{ #category : 'accessing' }
MiCoUsageMapBrowser >> mapVisualization [
	^ mainPresenter
]

{ #category : 'actions' }
MiCoUsageMapBrowser >> openSettings [
	"note: should use default settings infrastructure"

	^ MiCoUsageMapSettingsPresenter new
		  settings: specModel settings;
		  specModel: specModel;
		  openDialog
]

{ #category : 'accessing' }
MiCoUsageMapBrowser >> refresh [

	self runVisualization.
]

{ #category : 'dependencies' }
MiCoUsageMapBrowser >> release [
	self class instVarNames do: [ :n | self instVarNamed: n put: nil ]
]

{ #category : 'updating' }
MiCoUsageMapBrowser >> update [
	self deprecated: 'Use runVisualization method instead' transformWith: '`@receiver update' -> '`@receiver runVisualization'.
	self runVisualization 
]

{ #category : 'public' }
MiCoUsageMapBrowser >> updateBoxColor: aMiCoBox fromTags: tags [

	mainPresenter updateBoxColor: aMiCoBox fromTags: tags
]
