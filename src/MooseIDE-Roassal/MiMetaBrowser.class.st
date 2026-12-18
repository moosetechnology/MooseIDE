"
Meta description in a metamodel. I show the metamodel of the received entity: the classes of the metamodel, the properties and relations of the selected class, its comment, and a map of all the classes of the metamodel.

Accepted entities: a Moose object; its metamodel is shown and its own metaclass (metadescription) is selected.
Highlight: none.
Propagate: the selected class of the metamodel.

Collaborators:
- MiMetaBrowserModel, my model, keeps the selected metamodel class;
- entities, the tree of the metamodel classes (roots are the classes directly under Moose.Entity);
- propertiesRelationsTable and propertiesPropertiesTable, the relations and properties of the selected class;
- commentNoteBook, with the comment of the selected class and the code of its getter and setter;
- map, the map of all the metamodel classes.

Invariants:
- selecting a class (#selected:) updates the model, the comment, the properties and the toolbar;
- the class-side #helpMessage (help of the menu item) answers a fixed text, the first sentence of this comment.

Main API:
- class side: #open, #newModel;
- #followEntities:, #canFollowEntities:, #miSelectedEntities, #selected:.
"
Class {
	#name : 'MiMetaBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'commentNoteBook',
		'entities',
		'map',
		'propertiesRelationsTable',
		'propertiesPropertiesTable',
		'comment',
		'commentGetterPage',
		'commentSetterPage',
		'commentCommentPage',
		'getterCode',
		'setterCode',
		'propertiesNotebook'
	],
	#category : 'MooseIDE-Roassal-MetaBrowser',
	#package : 'MooseIDE-Roassal',
	#tag : 'MetaBrowser'
}

{ #category : 'accessing' }
MiMetaBrowser class >> defaultPreferredExtent [

	^ 750 @ 550
]

{ #category : 'world menu' }
MiMetaBrowser class >> helpMessage [

	^ 'Meta description in a metamodel'
]

{ #category : 'world menu' }
MiMetaBrowser class >> isInMooseMenu [

	^ true
]

{ #category : 'world menu' }
MiMetaBrowser class >> menuIconName [

	^ #mooseFame
]

{ #category : 'world menu' }
MiMetaBrowser class >> menuItem [

	^ #MetaBrowser
]

{ #category : 'world menu' }
MiMetaBrowser class >> menuParent [

	^ self oldBrowserMenuRoot
]

{ #category : 'world menu' }
MiMetaBrowser class >> menuPriority [

	^ self menuOldBrowsersPriority + 1
]

{ #category : 'instance creation' }
MiMetaBrowser class >> newModel [

	^ MiMetaBrowserModel new
]

{ #category : 'instance creation' }
MiMetaBrowser class >> open [
	<script>
	^ super open
]

{ #category : 'front-end' }
MiMetaBrowser class >> specificFrontEndClass [
	"I draw with Roassal"

	^ MiRoassalFrontEnd
]

{ #category : 'specs' }
MiMetaBrowser class >> title [

	^ 'Meta Browser'
]

{ #category : 'testing' }
MiMetaBrowser >> canFollowEntities: receivedEntities [

	^ self isCollectionOfMooseObjects: receivedEntities
]

{ #category : 'actions' }
MiMetaBrowser >> followEntities: aCollection [
	"An entity without metamodel (a bare MooseEntity) has no metamodel to show"

	| entity |
	super followEntities: aCollection.
	aCollection ifEmpty: [ ^ self ].
	entity := aCollection anyOne.
	entity metamodel ifNil: [ ^ self ].
	entities roots: (entity metamodel classes select: [ :class | class superclass fullName = 'Moose.Entity' ]).
	self selected: entity metadescription.
	map
		rootEntities: entity metamodel classes;
		run
]

{ #category : 'initialization' }
MiMetaBrowser >> initializeCommentNoteBook [

	comment := self newText.
	getterCode := self newCode.
	setterCode := self newCode.
	commentGetterPage := SpNotebookPage
		                     title: 'Getter'
		                     provider: [ getterCode ].
	commentSetterPage := SpNotebookPage
		                     title: 'Setter'
		                     provider: [ setterCode ].
	commentCommentPage := SpNotebookPage
		                      title: 'Comment'
		                      provider: [ comment ].
	commentNoteBook := self newNotebook.
	"Add a first page to select one page by default"
	commentNoteBook addPage: commentCommentPage
]

{ #category : 'initialization' }
MiMetaBrowser >> initializeEntities [

	entities := self newTree.
	entities
		children: [ :aMetaClass | aMetaClass subclasses ];
		display: [ :aMetaClass | aMetaClass name ].
	entities whenSelectedItemChangedDo: [ :element | 
		element ifNotNil: [ self selected: element ] ]
]

{ #category : 'initialization' }
MiMetaBrowser >> initializeLayout [

	| toolbar left |
	toolbar := SpBoxLayout newVertical.
	left := SpPanedLayout newTopToBottom
		        add: (SpPanedLayout newLeftToRight
				         add: entities;
				         add: propertiesNotebook;
				         yourself);
		        add: map;
		        yourself.
	self layout: (SpBoxLayout newTopToBottom
			 add: toolbar expand: false;
			 add: (SpPanedLayout newLeftToRight
					  positionOfSlider: 70 percent;
					  add: left;
					  add: commentNoteBook;
					  yourself);
			 yourself)
]

{ #category : 'initialization' }
MiMetaBrowser >> initializeMap [

	map := self instantiate: MiUMLVisualization.
	map classDescriptor: RSUMLClassDescriptor new forFame
]

{ #category : 'initialization' }
MiMetaBrowser >> initializePresenters [
	self initializeCommentNoteBook.
	self initializeEntities.
	self initializeProperties.
	self initializeMap.
	self initializeLayout
]

{ #category : 'initialization' }
MiMetaBrowser >> initializeProperties [

	propertiesNotebook := self newNotebook.
	propertiesRelationsTable := self newTable
		                            addColumn:
			                            (SpImageTableColumn
				                             title: 'Name'
				                             evaluated: #name);
		                            addColumn: (SpImageTableColumn
				                             title: 'Type'
				                             evaluated: [ :metaProperty | 
					                             metaProperty type name ]);
		                            yourself.
	propertiesPropertiesTable := self newTable
		                             addColumn:
			                             (SpImageTableColumn
				                              title: 'Name'
				                              evaluated: #name);
		                             addColumn: (SpImageTableColumn
				                              title: 'Type'
				                              evaluated: [ :metaProperty | 
					                              metaProperty type name ]);
		                             yourself.
	propertiesRelationsTable whenSelectedDo: [ :property | 
		self updateCommentOf: property ].
	propertiesPropertiesTable whenSelectedDo: [ :property | 
		self updateCommentOf: property ].
	propertiesNotebook
		addPageTitle: 'Relations' provider: [ propertiesRelationsTable ];
		addPageTitle: 'Properties' provider: [ propertiesPropertiesTable ]
]

{ #category : 'enumerating' }
MiMetaBrowser >> selected: anEntity [

	specModel selectedEntities: { anEntity }.
	self updateCommentOf: anEntity.
	self updateProperty.
	self updateToolbar
]

{ #category : 'initialization' }
MiMetaBrowser >> updateCommentOf: mooseDescription [

	mooseDescription isFM3Property
		ifTrue: [ 
			comment text: mooseDescription comment.
			getterCode text: mooseDescription compiledMethod sourceCode.
			setterCode text:
				((mooseDescription implementingClass lookupSelector:
					  (mooseDescription implementingSelector , ':') asSymbol)
					 ifNil: [ '' ]
					 ifNotNil: [ :method | method compiledMethod sourceCode ]).
			commentNoteBook pages: { 
					commentCommentPage.
					commentGetterPage }.
			setterCode text ifNotEmpty: [ 
				commentNoteBook addPage: commentSetterPage ] ]
		ifFalse: [ 
			comment text: (mooseDescription implementingClass
					 ifNil: [ 'No Comment' ]
					 ifNotNil: [ :class | class comment ]).
			commentNoteBook pages: { commentCommentPage } ]
]

{ #category : 'initialization' }
MiMetaBrowser >> updateProperty [

	propertiesRelationsTable items: specModel selectedEntities first allComplexProperties
]
