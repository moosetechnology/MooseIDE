"
I am a browser showing a System Complexity visualization on classes: each class is a box whose width, height and color show three metrics, in their inheritance hierarchy.

Accepted entities: a Moose group; only its classes are kept, the others are rejected (with a message).
Highlight: the received entities, in the visualization.
Propagate: the entities selected in the visualization or, if none, all the displayed classes.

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
- MiSystemComplexityModel, my model, keeps the classes and the metrics;
- MiSystemComplexityVisualization (class-side #mapClass) draws the visualization.

Invariants:
- I do not tag entities yet;
- #buildVisualization is deprecated, use #runVisualization.

Main API:
- class side: #open, #newModel, #mapClass;
- #followEntity:, #canFollowEntity:, #runVisualization.
"
Class {
	#name : 'MiSystemComplexityBrowser',
	#superclass : 'MiAbstractVisualizationBrowser',
	#category : 'MooseIDE-Visualization-System Complexity',
	#package : 'MooseIDE-Visualization',
	#tag : 'System Complexity'
}

{ #category : 'accessing' }
MiSystemComplexityBrowser class >> mapClass [

	^MiSystemComplexityVisualization
]

{ #category : 'world menu' }
MiSystemComplexityBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ (self buildMenuItemIn: aBuilder) withSeparatorAfter
]

{ #category : 'world menu' }
MiSystemComplexityBrowser class >> menuItem [

	^ #SystemComplexityBrowser
]

{ #category : 'world menu' }
MiSystemComplexityBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 6
]

{ #category : 'instance creation' }
MiSystemComplexityBrowser class >> newModel [

	^ MiSystemComplexityModel new
]

{ #category : 'instance creation' }
MiSystemComplexityBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiSystemComplexityBrowser class >> title [

	^ 'System complexity'
]

{ #category : 'actions' }
MiSystemComplexityBrowser >> buildVisualization [

	self
		deprecated: 'Use runVisualization method instead'
		transformWith:
		'`@receiver buildVisualization' -> '`@receiver runVisualization'.
	self runVisualization
]

{ #category : 'testing' }
MiSystemComplexityBrowser >> canFollowEntity: anObject [

	^ anObject isMooseObject and: [ anObject isCollection ]
]

{ #category : 'testing' }
MiSystemComplexityBrowser >> canTagEntities [

	self flag: 'No for now, but will need to be implemented'.
	^ false
]

{ #category : 'actions' }
MiSystemComplexityBrowser >> followEntity: aMooseGroup [

	| newGroup |
	super followEntity: aMooseGroup.
	newGroup := (aMooseGroup select: [ :e | e isClass ]) asMooseGroup.

	newGroup ifEmpty: [
			self inform: 'System Complexity:
All received entities were rejected'.
			^ self ].

	newGroup size < aMooseGroup size ifTrue: [
			self inform: (String streamContents: [ :s |
						 s
							 << 'SystemComplexity:';
							 cr;
							 << (aMooseGroup size - newGroup size) asString;
							 << ' rejected entities.' ]) ].

	specModel entities: newGroup.
	self runVisualization
]

{ #category : 'accessing' }
MiSystemComplexityBrowser >> visualization [

	^ mainPresenter
]
