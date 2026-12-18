"
Purpose: presenter to create a new tag, either static (extent, entities tagged explicitly) or dynamic (intent, entities tagged by a query).
Collaborators: MiTagBrowser (opens it through #createTag), MiTagModel (creates the tag).
Invariants: inherits from MiTagAbstractPresenter; the title is Create tag.
Main API: #setExtentForm, #setIntentForm, #submit.
"
Class {
	#name : 'MiTagCreationPresenter',
	#superclass : 'MiTagAbstractPresenter',
	#instVars : [
		'intentButton',
		'extentButton',
		'queryListLabeled'
	],
	#category : 'MooseIDE-Tagging-Browser',
	#package : 'MooseIDE-Tagging',
	#tag : 'Browser'
}

{ #category : 'private' }
MiTagCreationPresenter >> connectPresenters [

	extentButton action: [ self setExtentForm ].
	intentButton action: [ self setIntentForm ].
]

{ #category : 'accessing' }
MiTagCreationPresenter >> extentButton [

	^ extentButton
]

{ #category : 'initialization' }
MiTagCreationPresenter >> initializeFormLayout [

	^ SpBoxLayout newTopToBottom
		  spacing: 5;
		  add: (SpBoxLayout newLeftToRight
				   add: extentButton;
				   add: intentButton;
				   yourself)
		  expand: false;
		  add: self formLayout expand: true;
		  add: queryListLabeled expand: false;
		  yourself
]

{ #category : 'initialization' }
MiTagCreationPresenter >> initializePresenters [
	
	extentButton := self newToggleButton
		state: true;
		label: 'Static'.
	intentButton := self newToggleButton
		state: false;
		label: 'Dynamic'.
	super initializePresenters 
]

{ #category : 'initialization' }
MiTagCreationPresenter >> initializeTagDescriptionPresenters [

	super initializeTagDescriptionPresenters. 
	queryListLabeled := MiPresenter new
		layout: (SpBoxLayout newTopToBottom
			add: 'Query' asPresenter expand: false;
			add: queryList expand: false;
			yourself);
		 hide.

]

{ #category : 'accessing' }
MiTagCreationPresenter >> intentButton [

	^ intentButton
]

{ #category : 'testing' }
MiTagCreationPresenter >> isIntentSubmit [

	self specModel
		createDynamicTag: nameField text
		description: descriptionField text
		color: colorPicker color
		category: categorySelection selectedItem
		query: queryList selectedItem
]

{ #category : 'testing' }
MiTagCreationPresenter >> notIntentSubmit [

	self specModel
				createTag: nameField text
				description: descriptionField text
				color: colorPicker color
				category: categorySelection selectedItem
]

{ #category : 'accessing' }
MiTagCreationPresenter >> queryListLabeled [

	^ queryListLabeled
]

{ #category : 'private' }
MiTagCreationPresenter >> setExtentForm [

	isIntent ifFalse: [ 
		extentButton state: true.
		^ self ].

	intentButton state: false.
	queryListLabeled hide.
	super setExtentForm 
]

{ #category : 'private' }
MiTagCreationPresenter >> setIntentForm [

	isIntent ifTrue: [ 
		intentButton state: true.
		^ self ].

	extentButton state: false.
	queryListLabeled show.
	super setIntentForm 
]
