"
I am the Moose browser that replaces the Pharo playground.

Accepted entities: anything.
Highlight: none.
Propagate: the result of evaluating the code of the playground (the selected text, or the current line).

Bindings:
- #receivedEntity: the latest received entity;
- a binding for each model in the Moose root (with its first letter in lowercase).
See the Bindings button.

Collaborators:
- MiPlaygroundModel, my model, keeps the received entities and answers the selected item;
- playground, an MiPlayground (subclass of StPlaygroundPresenter), whose first page holds the code and its bindings.

Invariants:
- I am registered as the #workspace tool of the image (class-side #register, done in #initialize), so I replace the Pharo playground;
- I have no browser toolbar (class-side #shouldBuildToolbar answers false), do not tag entities and have no settings.

Main API:
- class side: #open, #newModel, #register;
- #followEntity:, #canFollowEntity:, #miSelectedItem;
- #evaluateFirstPage, #miInspect.
"
Class {
	#name : 'MiPlaygroundBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'playground'
	],
	#category : 'MooseIDE-NewTools-Playground',
	#package : 'MooseIDE-NewTools',
	#tag : 'Playground'
}

{ #category : 'accessing' }
MiPlaygroundBrowser class >> defaultPreferredExtent [

	^ StPlaygroundPresenter defaultPreferredExtent
]

{ #category : 'accessing' }
MiPlaygroundBrowser class >> defaultTitle [ 

	^ 'Moose Playground'
]

{ #category : 'class initialization' }
MiPlaygroundBrowser class >> initialize [
	"Make playground active by default"

	super initialize.
	self register
]

{ #category : 'world menu' }
MiPlaygroundBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ aBuilder
		  item: self menuLabel;
		  parent: #Moose;
		  label: self menuLabel;
		  icon: MooseIcons mooseIcon;
		  help: 'Playground enhanced for usage in Moose';
		  order: MiAbstractBrowser menuPharoToolsPriority + 2;
		  action: [ self open ];
		  withSeparatorAfter;
		  yourself
]

{ #category : 'world menu' }
MiPlaygroundBrowser class >> menuLabel [

	^ 'Moose Playground'
]

{ #category : 'instance creation' }
MiPlaygroundBrowser class >> newModel [

	^ MiPlaygroundModel new
]

{ #category : 'instance creation' }
MiPlaygroundBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'as yet unclassified' }
MiPlaygroundBrowser class >> receivedEntityBindingName [

	^ 'receivedEntity'
]

{ #category : 'finalization' }
MiPlaygroundBrowser class >> register [
	"Add ourselves to registry. See [Smalltalk tools]"

	<script>
	self registerToolsOn: Smalltalk tools
]

{ #category : 'tools registry' }
MiPlaygroundBrowser class >> registerToolsOn: registry [
	"Add ourselves to registry. See [Smalltalk tools]"

	registry register: self as: #workspace
]

{ #category : 'testing' }
MiPlaygroundBrowser class >> shouldBuildToolbar [

	^ false
]

{ #category : 'specs' }
MiPlaygroundBrowser class >> title [

	^ 'Moose Playground'
]

{ #category : 'testing' }
MiPlaygroundBrowser >> canFollowEntity: anObject [

	^ true
]

{ #category : 'testing' }
MiPlaygroundBrowser >> canPropagate [

	^ true
]

{ #category : 'testing' }
MiPlaygroundBrowser >> canTagEntities [

	^ false
]

{ #category : 'layout' }
MiPlaygroundBrowser >> defaultLayout [

	^ SpBoxLayout newVertical
		  add: playground;
		  yourself
]

{ #category : 'private' }
MiPlaygroundBrowser >> entitiesFrom: anObject [
	"The playground accepts anything: answer anObject as a collection of entities (a String is a single entity)"

	anObject ifNil: [ ^ #(  ) ].
	^ (anObject isCollection and: [ anObject isString not ])
		  ifTrue: [ anObject ]
		  ifFalse: [ { anObject } ]
]

{ #category : 'actions' }
MiPlaygroundBrowser >> evaluateFirstPage [

	^ playground firstPage evaluate
]

{ #category : 'actions' }
MiPlaygroundBrowser >> followEntity: anEntity [

	specModel entities: (self entitiesFrom: anEntity).
	playground firstPage interactionModel addBinding: (WorkspaceVariable
			 key: self class receivedEntityBindingName
			 value: anEntity)
]

{ #category : 'testing' }
MiPlaygroundBrowser >> hasSettings [

	^ false
]

{ #category : 'initialization' }
MiPlaygroundBrowser >> initializePresenters [

	super initializePresenters.
	playground := self instantiate: MiPlayground
]

{ #category : 'actions' }
MiPlaygroundBrowser >> miInspect [

	MiInspectorBrowser inspect: self evaluateFirstPage
]

{ #category : 'accessing' }
MiPlaygroundBrowser >> miSelectedItem [

	^ specModel miSelectedItem
]

{ #category : 'actions' }
MiPlaygroundBrowser >> updateToolbar [

	playground millerList pages first updateToolbar
]
