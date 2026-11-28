"
Prepares the export of entities as a CSV file. Allows to choose the columns to export, to add custom columns, and to add a comment for each entity.

Accepted entities: anything; it is converted to a MooseGroup.
Highlight: none.
Propagate: all the entities of the table.
The toolbar allows to choose the property columns, create a custom column (a query), show the comments column, clear the entities and export them to a CSV file.

Collaborators:
- MiExportModel, my model, keeps the entities, their comments and the columns, and writes the CSV file;
- entitiesTable, the table of entities, one column per column of the model;
- MiExportBrowserNewColumnPresenter, to create a custom column.

Invariants:
- receiving entities clears the columns, then adds a column for each property common to all the entities.

Main API:
- class side: #open, #newModel;
- #followEntity:, #canFollowEntity:, #miSelectedItem;
- #updateTable, #exportEntitiesToCSV, #toggleCommentsColumn, #clearEntities.
"
Class {
	#name : 'MiExportBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'toolbar',
		'entitiesTable',
		'commentsButton',
		'commentsAreShown',
		'entitiesCountLabel'
	],
	#category : 'MooseIDE-Export-Browser',
	#package : 'MooseIDE-Export',
	#tag : 'Browser'
}

{ #category : 'actions' }
MiExportBrowser class >> commentColumnTitle [

	^ 'Comment'
]

{ #category : 'world menu' }
MiExportBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiExportBrowser class >> menuIconName [

	^ #smallExport
]

{ #category : 'world menu' }
MiExportBrowser class >> menuItem [

	^ #Exporter
]

{ #category : 'world menu' }
MiExportBrowser class >> menuPriority [

	^ self menuMetaToolsPriority + 3
]

{ #category : 'specs' }
MiExportBrowser class >> newModel [

	^ MiExportModel new
]

{ #category : 'instance creation' }
MiExportBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiExportBrowser class >> title [

	^ 'Entities exporter'
]

{ #category : 'columns management' }
MiExportBrowser >> addCommentsColumn [

	entitiesTable addColumn: ((SpStringTableColumn
			  title: self class commentColumnTitle
			  evaluated: [ :entity | self commentOf: entity ])
			 beEditable;
			 onAcceptEdition: [ :entity :comment |
				 self specModel comment: entity with: comment ];
			 yourself).
	entitiesTable refresh
]

{ #category : 'testing' }
MiExportBrowser >> canFollowEntity: anObject [

	^ true
]

{ #category : 'initialization' }
MiExportBrowser >> clearButton [

	^ self newToolbarButton
		  label: 'Clear Entities';
		  icon: (self iconNamed: #remove);
		  action: [ self clearEntities ]
]

{ #category : 'initialization' }
MiExportBrowser >> clearEntities [

	self specModel clearEntities
]

{ #category : 'columns management' }
MiExportBrowser >> columnAdded: aColumn [

	"Update table recreate fully the table, we should be able to simply add the column"

	self updateTable
]

{ #category : 'initialization' }
MiExportBrowser >> columnChoiceButton [

	| choiceButton |
	choiceButton := self newToolbarButton
		                label: 'Chose columns';
		                icon: (self iconNamed: #mooseProperties).
	choiceButton action: [ 
		| popup |
		(popup := self newPopover)
			relativeTo: choiceButton;
			bePositionRight;
			presenter: self propertiesListForPopover;
			popup ].
	^ choiceButton
]

{ #category : 'columns management' }
MiExportBrowser >> columnRemoved: aColumn [

	"Update table recreate fully the table, we should be able to simply remove the column"

	self updateTable
]

{ #category : 'accessing' }
MiExportBrowser >> commentOf: anEntity [

	^ self specModel commentOf: anEntity
]

{ #category : 'accessing' }
MiExportBrowser >> commentsAreShown [

	^ commentsAreShown ifNil: [ commentsAreShown := false ]
]

{ #category : 'accessing' }
MiExportBrowser >> commentsAreShown: anObject [

	commentsAreShown := anObject
]

{ #category : 'initialization' }
MiExportBrowser >> commentsButton [

	^ commentsButton := self newToolbarButton
		                    label: 'Toggle comments';
		                    icon: (self iconNamed: #mooseEditor);
		                    action: [ :button | self toggleCommentsColumn ]
]

{ #category : 'accessing' }
MiExportBrowser >> commonPropertiesIn: aMooseGroup [

	| properties mooseDescriptions |
	aMooseGroup ifEmpty: [ ^ aMooseGroup ].
	mooseDescriptions := (aMooseGroup collect: [ :entity | entity metadescription ]) asSet.
	properties := ((mooseDescriptions collect: #allPrimitiveProperties) fold: [ :availableProperties :entityProperty | availableProperties & entityProperty ])
		              sorted: #name ascending.

	"Show only 5 properties, so it is still readable wothout having to expand the browser."
	^ properties size <= 5
		  ifTrue: [ properties ]
		  ifFalse: [ properties first: 5 ]
]

{ #category : 'initialization' }
MiExportBrowser >> customQueryButton [

	^ self newToolbarButton
		  label: 'Create custom column';
		  icon: (self iconNamed: #mooseEvaluator);
		  action: [
				  MiExportBrowserNewColumnPresenter new
					  exportModel: self specModel;
					  open ];
		  yourself
]

{ #category : 'layout' }
MiExportBrowser >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: (SpOverlayLayout new
				   child: toolbar;
				   addOverlay: entitiesCountLabel withConstraints: [ :c |
					   c
						   vAlignCenter;
						   hAlignEnd ];
				   yourself)
		  height: 50;
		  add: entitiesTable;
		  yourself
]

{ #category : 'actions' }
MiExportBrowser >> exportEntitiesToCSV [

	| file |
	file := UIManager default
		        chooseForSaveFileReference: 'Chose export destination'
		        extensions: #( 'csv' )
		        path: 'entities.csv' asFileReference.
	file ifNotNil: [
			file writeStreamDo: [ :stream | self specModel writeCSVOn: stream ].
			UIManager default
				inform: 'Entities exported.
Click to show in folder'
				actionOnClick: [ file openInOSFileBrowser ] ]
]

{ #category : 'actions' }
MiExportBrowser >> followEntity: anEntity [

	self updateEntitiesListWith: anEntity asMooseGroup.
	self updateEntitiesCountLabel
]

{ #category : 'initialization' }
MiExportBrowser >> initializePresenters [

	entitiesCountLabel := self newLabel label: 'xxx'.
	self initializeToolbar.
	self initializeTable
]

{ #category : 'initialization' }
MiExportBrowser >> initializeTable [

	entitiesTable := self newTable beResizable.
]

{ #category : 'initialization' }
MiExportBrowser >> initializeToolbar [

	toolbar := self newToolbar
		           addItem: self columnChoiceButton;
		           addItem: self customQueryButton;
		           addItem: self commentsButton;
		           addItem: (self newToolbarButton
				            label: 'Export to CSV';
				            icon: (self iconNamed: #smallExport);
				            action: [ self exportEntitiesToCSV ]);
		           addItem: self clearButton
]

{ #category : 'event handling' }
MiExportBrowser >> listEntityChanged [

	self updateTable
]

{ #category : 'accessing' }
MiExportBrowser >> miSelectedItem [

	^ entitiesTable items
]

{ #category : 'columns management' }
MiExportBrowser >> propertiesListForPopover [

	| list |
	list := self instantiate: SpFilteringSelectableListPresenter.
	list addStyle: 'largeList'.

	list
		display: [ :property | property name ];
		onActivation: [ :property |
				self specModel addColumnForProperty: property.
				self updateTable ];
		onDeactivation: [ :property |
				self specModel removeColumnForProperty: property.
				self updateTable ].

	list items: ((self miSelectedItem flatCollectAsSet: [ :entity |
			  entity metadescription allPrimitiveProperties ])
		 , (self specModel columns reject: #isPropertyColumn) sorted:
			 [ :property | self showsProperty: property ] descending
			 , #name ascending).

	list selectItems:
		(list items select: [ :property | self showsProperty: property ]).

	^ list
]

{ #category : 'columns management' }
MiExportBrowser >> removeCommentsColumn [

	entitiesTable columns: (entitiesTable columns reject: [ :column | 
			 column title = self class commentColumnTitle ]).
	entitiesTable refresh
]

{ #category : 'testing' }
MiExportBrowser >> showsProperty: aFM3Property [

	^ entitiesTable columns anySatisfy: [ :column | 
		  column title = aFM3Property name ]
]

{ #category : 'columns management' }
MiExportBrowser >> toggleCommentsColumn [

	self commentsAreShown
		ifTrue: [ 
			self removeCommentsColumn.
			self commentsAreShown: false ]
		ifFalse: [ 
			self addCommentsColumn.
			self commentsAreShown: true ]
]

{ #category : 'columns management' }
MiExportBrowser >> updateEntitiesCountLabel [

	| size |
	size := self specModel entities size.

	entitiesCountLabel label: size asString , (size > 1
			 ifTrue: [ ' entity' asEnglishPlural ]
			 ifFalse: [ ' entity' ])
]

{ #category : 'columns management' }
MiExportBrowser >> updateEntitiesListWith: aMooseGroup [

	self specModel clearColumns.
	(self commonPropertiesIn: aMooseGroup) do: [ :property |
		self specModel addColumnForProperty: property ].
	self specModel entitiesList: aMooseGroup.

	self updateTable
]

{ #category : 'columns management' }
MiExportBrowser >> updateTable [

	entitiesTable columns: {  }.
	self specModel columns do: [ :columnModel |
			entitiesTable addColumn: (SpStringTableColumn
					 title: columnModel name
					 evaluated: [ :entity | columnModel printValueFor: entity ])
					yourself ].
	entitiesTable items: self specModel entitiesList.


	self commentsAreShown ifTrue: [ self addCommentsColumn ].
	self updateEntitiesCountLabel.

	entitiesTable refresh
]
