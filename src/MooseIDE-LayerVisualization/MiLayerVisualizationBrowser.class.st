"
I am a visualization that is used to partition a model into layers and show the links between layers.

Accepted entities: a Moose object; the Moose model is accessed from it.
The model that is propagated should have a description that specifies the structure of the visualization. This is done programmatically by subclassing MiLayerVisualizationModel.
Highlight: none.
Propagate: nothing (#miSelectedItem answers nil).

Collaborators:
- MiLayerVisualizationModel: on each reception, I replace my model by an instance of the first of its subclasses that applies to the Moose model (MiLayerVisualizationModel class>>#findModelApplicableTo:);
- visualization, an MiLayerVisualization, which draws the layers.

Invariants:
- I have no class-side #newModel: my model is chosen when an entity is received; if no subclass applies, nothing is shown;
- I have no settings.

Main API:
- class side: #open;
- #followEntities:, #canFollowEntity:, #runVisualization.
"
Class {
	#name : 'MiLayerVisualizationBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'visualization'
	],
	#category : 'MooseIDE-LayerVisualization-Presenters',
	#package : 'MooseIDE-LayerVisualization',
	#tag : 'Presenters'
}

{ #category : 'accessing' }
MiLayerVisualizationBrowser class >> defaultPreferredExtent [

	^ self currentWorld extent
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> menuCommandOn: aBuilder [
	
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> menuItem [

	^ #MiLayerVisualizationBrowser
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 1
]

{ #category : 'world menu' }
MiLayerVisualizationBrowser class >> title [

	^ 'Layer visualization'
]

{ #category : 'testing' }
MiLayerVisualizationBrowser >> canFollowEntity: anObject [

	^ anObject isMooseObject
]

{ #category : 'layout' }
MiLayerVisualizationBrowser >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: visualization;
		  yourself
]

{ #category : 'actions' }
MiLayerVisualizationBrowser >> followEntities: aCollection [
	"My model class depends on the Moose model of the received entities, so it is chosen before super passes them to it"

	| mooseModel modelClass |
	mooseModel := aCollection isMooseModel
		              ifTrue: [ aCollection ]
		              ifFalse: [ aCollection mooseModel ].
	modelClass := MiLayerVisualizationModel findModelApplicableTo: mooseModel.
	modelClass ifNil: [ ^ self ].
	specModel := modelClass new
		             browser: self;
		             yourself.
	super followEntities: aCollection.
	self runVisualization
]

{ #category : 'testing' }
MiLayerVisualizationBrowser >> hasSettings [

	^ false
]

{ #category : 'initialization' }
MiLayerVisualizationBrowser >> initializePresenters [

	visualization := self instantiate: MiLayerVisualization
]

{ #category : 'accessing' }
MiLayerVisualizationBrowser >> miSelectedItem [

	^ nil
]

{ #category : 'actions' }
MiLayerVisualizationBrowser >> runVisualization [

	visualization run
]
