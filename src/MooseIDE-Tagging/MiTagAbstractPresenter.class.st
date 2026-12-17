"
Purpose: abstract presenter of the right part of the tag browser, a form to enter the information of a tag (name, description, color, category, query).
Collaborators: MiTagBrowser (tagBrowser, its owner and the access to MiTagModel), MiTagCreationPresenter and MiTagEditionPresenter (concrete subclasses).
Invariants: #title gives the window title (#windowTitle, the Spec hook, answers it); subclasses override #title.
Main API: #title, #windowTitle, #submit, #initializeLayout.
"
Class {
	#name : 'MiTagAbstractPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'colorPicker',
		'cancelButton',
		'submitButton',
		'nameField',
		'descriptionField',
		'categorySelection',
		'isIntent',
		'queryList',
		'tagBrowser'
	],
	#category : 'MooseIDE-Tagging-Browser',
	#package : 'MooseIDE-Tagging',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiTagAbstractPresenter >> cancelButton [

	^ cancelButton
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> categorySelection [

	^ categorySelection
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> checkFormInputs [

	nameField text ifEmpty: [ ^ false ].
	^ true
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> close [

	owner close
]

{ #category : 'brokerage' }
MiTagAbstractPresenter >> consume: aQuery [

	self updateQueryList
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> fetchQueries [

	^ (tagBrowser application itemsFor: FQAbstractQuery) asOrderedCollection
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> formLayout [

	^ SpBoxLayout newTopToBottom
		  spacing: 10;
		  add: (SpBoxLayout newLeftToRight
				   spacing: 5;
				   add: (SpBoxLayout newTopToBottom
						    add: 'Name' asPresenter expand: false;
						    add: nameField expand: false;
						    yourself);
				   add: (SpBoxLayout newTopToBottom
						    add: 'Category (optional)';
						    add: categorySelection;
						    yourself)
				   width: 200;
				   yourself)
		  expand: false;
		  add: (SpBoxLayout newTopToBottom
				   add: 'Description (optional)' asPresenter expand: false;
				   add: descriptionField expand: true;
				   yourself)
		  expand: true ;
		yourself
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> initialize [

	super initialize.
	isIntent := false.

]

{ #category : 'initialization' }
MiTagAbstractPresenter >> initializeDialogButtonsLayout [

	^SpBoxLayout newLeftToRight
		hAlignEnd ;
		add: cancelButton expand: false ;
		add: submitButton expand: false ;
		yourself
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> initializeFormLayout [

	self subclassResponsibility
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> initializeLayout [

	| sep colorPickerWidth colorPickerLayout |
	self layout: (SpBoxLayout newTopToBottom spacing: 5).

	colorPickerWidth := 240.
	
	sep := self newLabel addStyle: 'vRule'.

	colorPickerLayout := SpBoxLayout newTopToBottom
		add: (SpBoxLayout newLeftToRight
			add: 'Tag Color' asPresenter;
			hAlignCenter;
			yourself)
		width: colorPickerWidth;
		add: colorPicker  ;
		yourself.
	
	self initializeFormLayout.

	self layout
		add:  (SpBoxLayout newLeftToRight
			spacing: 10;
			add: colorPickerLayout width: colorPickerWidth ;
			add: sep width: 2;
			add: (SpBoxLayout newTopToBottom
			spacing: 5;
				add: (self initializeFormLayout) expand: true fill: true;
				add: self initializeDialogButtonsLayout expand: false ;
				yourself);
		yourself)

]

{ #category : 'initialization' }
MiTagAbstractPresenter >> initializePresenters [

	submitButton := self newButton 
		label: 'Add' ;
		action: [ self submit ].
	cancelButton := self newButton 
		label: 'Cancel' ;
		action: [ self close ].

	colorPicker := self newColorPicker
		setColor: Color random.
	
	self initializeTagDescriptionPresenters.

	self initializeLayout
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> initializeTagDescriptionPresenters [

	nameField := self newTextInput.
	descriptionField := self newText.
	categorySelection := self newDropList
		sortingBlock: [ :item |
			item model
				ifNil: [ '' ]
				ifNotNil: [ :category | category name ] ]
		ascending;
		display: [ :cat | cat ifNil: [ '' ] ifNotNil: [ cat name ] ].
	queryList := self newDropList
		startWithoutSelection;
		display: [ :query | self stringForQuery: query ].

]

{ #category : 'testing' }
MiTagAbstractPresenter >> isIntentSubmit [

	self subclassResponsibility 
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> nameField [

	^ nameField
]

{ #category : 'testing' }
MiTagAbstractPresenter >> notIntentSubmit [

	self subclassResponsibility 
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> queryList [

	^ queryList
]

{ #category : 'brokerage' }
MiTagAbstractPresenter >> remove: aQuery [

	self updateQueryList
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> reset [

	colorPicker setColor: Color random.
	nameField text: ''.
	descriptionField text: ''.
	categorySelection resetSelection.
	queryList resetSelection.
	self updateQueryList
]

{ #category : 'private' }
MiTagAbstractPresenter >> setExtentForm [

	isIntent := false.
	self update
]

{ #category : 'private' }
MiTagAbstractPresenter >> setIntentForm [

	isIntent := true.

	self update
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> specModel [

	^tagBrowser specModel
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> stringForQuery: aQuery [

	| queryText contractor |
	queryText := aQuery ifNil: [ '' ] ifNotNil: [ 
		             String streamContents: [ :aStream | 
			             aQuery storeWithParentsOn: aStream ] ].
	contractor := LbCContractor new addStrategy:
		              (LbCEllipsisStrategy new
			               separator: '...';
			               upTo: 50;
			               yourself).
	^ contractor reduce: queryText
]

{ #category : 'initialization' }
MiTagAbstractPresenter >> submit [

	| tag |
	self checkFormInputs ifFalse: [ ^ self ].

	tag := isIntent
		       ifTrue: [ self isIntentSubmit ]
		       ifFalse: [ self notIntentSubmit ].

	tag ifNil: [
			self alert:
				'This tag name is already in use. Please choose a different one.' ].

	tagBrowser refreshTagList.
	self close
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> submitButton [

	^ submitButton
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> tagBrowser: aTagBrowser [

	tagBrowser := aTagBrowser.
	self updateQueryList.
	self updateCategories
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> title [

	^ 'Create tag'
]

{ #category : 'private' }
MiTagAbstractPresenter >> updateCategories [
	"allow to have no category, hence the first nil element"

	categorySelection items: { nil }, (self specModel allCategories)
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> updateQueryList [

	queryList items: self fetchQueries
]

{ #category : 'accessing' }
MiTagAbstractPresenter >> windowTitle [
	"Spec hook for the window title"

	^ self title
]
