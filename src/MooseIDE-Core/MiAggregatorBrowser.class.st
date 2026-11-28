"
A small tool to gather a set of entities. Propagate entities to it from any other tool and it accumulates them. You can propagate several sets of entities; when you are done, you can propagate all of them together.

Accepted entities: a Moose object, or a collection of them. They are added to the entities already gathered.
Highlight: none.
Propagate: the selected entities or, if none, all the gathered entities.
The ""Remove"" button removes the selected entities, ""Clear"" removes all of them.

Collaborators:
- MiAggregatorModel, my model, keeps the gathered entities and the selected ones, and calls back #updateEntityList: when they change;
- lstEntities, the list of the gathered entities, and statusBar, which shows how many there are.

Invariants:
- a single received entity is wrapped in a collection before being given to the model.

Main API:
- class side: #open, #newModel;
- #followEntity:, #canFollowEntity:, #miSelectedItem;
- #updateEntityList:, #updateStatusBar: called by the model.
"
Class {
	#name : 'MiAggregatorBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'btnClear',
		'statusBar',
		'lstEntities',
		'btnRemove'
	],
	#category : 'MooseIDE-Core-Logger',
	#package : 'MooseIDE-Core',
	#tag : 'Logger'
}

{ #category : 'world menu' }
MiAggregatorBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiAggregatorBrowser class >> menuItem [

	^#AccumulatorBrowser
]

{ #category : 'world menu' }
MiAggregatorBrowser class >> menuPriority [

	^ self menuMetaToolsPriority + 2
]

{ #category : 'instance creation' }
MiAggregatorBrowser class >> newModel [

	^ MiAggregatorModel new
]

{ #category : 'instance creation' }
MiAggregatorBrowser class >> open [
	<script>
	^ super open
]

{ #category : 'world menu' }
MiAggregatorBrowser class >> title [
	^ 'Aggregator Browser'
]

{ #category : 'private - testing' }
MiAggregatorBrowser >> btnClear [

	^btnClear
]

{ #category : 'private - testing' }
MiAggregatorBrowser >> btnRemove [

	^btnRemove
]

{ #category : 'testing' }
MiAggregatorBrowser >> canFollowEntity: anObject [

	^anObject isMooseObject
]

{ #category : 'utilities' }
MiAggregatorBrowser >> entityDescription: entity [

	^String streamContents: [ :st |
		st
			<< entity name ;
			<< ' - ' ;
			<< entity metadescription name ;
			<< ' (' ;
			<< entity mooseName ;
			<< ')'
	]
]

{ #category : 'actions' }
MiAggregatorBrowser >> followEntity: anObject [

	anObject isCollection
		ifTrue: [ specModel newEntities: anObject ]
		ifFalse: [ specModel newEntities: { anObject } ]

]

{ #category : 'initialization' }
MiAggregatorBrowser >> initializeLayout [

	self layout: (SpBoxLayout newTopToBottom
		add: lstEntities expand: true ;
		add: (SpBoxLayout newLeftToRight
				add: btnRemove expand: false ;
				add: btnClear expand: false ;
				yourself)
		expand: false ;
		add: statusBar expand: false ;
		yourself)
]

{ #category : 'initialization' }
MiAggregatorBrowser >> initializeListEntities [

	lstEntities := self newFilteringList.
	lstEntities listPresenter beMultipleSelection.
	lstEntities display: [ :entity | self entityDescription: entity ].

	lstEntities whenSelectionChangedDo: [ :selection | 
		specModel selectedEntities: selection selectedItems ]
]

{ #category : 'initialization' }
MiAggregatorBrowser >> initializePresenters [

	super initializePresenters.

	self initializeListEntities.

	btnRemove := self newButton
		label: 'Remove';
		action: [ specModel removeSelectedEntities ].
	btnClear := self newButton
		label: 'Clear';
		action: [ specModel clearEntities ].

	statusBar := self newLabel.
	self updateStatusBar.

	self initializeLayout
]

{ #category : 'accessing' }
MiAggregatorBrowser >> miSelectedItem [

	^specModel selectedEntities ifEmpty: [ specModel entities ]
]

{ #category : 'utilities' }
MiAggregatorBrowser >> updateEntityList: entities [

	lstEntities items: entities.

	self updateStatusBar 
]

{ #category : 'utilities' }
MiAggregatorBrowser >> updateStatusBar [

	^String streamContents: [ :stream |
		stream
			<< 'Entity list: ' ;
			<< specModel numberOfEntities asString ;
			<< ' | Selected entities: ' ;
			<< specModel numberOfSelectedEntities asString.
		statusBar label: stream contents
	]
]
