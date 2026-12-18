"
Purpose: small presenter to create a new tag category by entering its name.
Collaborators: MiTagCategoriesPresenter (its owner, which opens and closes it), MiTagModel (creates the category).
Invariants: closes itself through its owner after a submit or a cancel.
Main API: #submit.
"
Class {
	#name : 'MiTagCategoryCreationPresenter',
	#superclass : 'MiPresenter',
	#instVars : [
		'nameField',
		'cancelButton',
		'submitButton',
		'tagModel'
	],
	#category : 'MooseIDE-Tagging-Browser',
	#package : 'MooseIDE-Tagging',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiTagCategoryCreationPresenter >> cancelButton [

	^ cancelButton
]

{ #category : 'initialization' }
MiTagCategoryCreationPresenter >> connectPresenters [

	submitButton action: [ self submit ].
	cancelButton action: [ self owner closeCategoryCreationForm ]
]

{ #category : 'initialization' }
MiTagCategoryCreationPresenter >> initializeLayout [

	self layout: (SpBoxLayout newLeftToRight
			 spacing: 2;
			 add: (SpBoxLayout newLeftToRight
					  vAlignCenter;
					  add: nameField;
					  yourself);
			 add: submitButton width: submitButton icon width + 10;
			 add: cancelButton width: cancelButton icon width + 10;
			 yourself)
]

{ #category : 'initialization' }
MiTagCategoryCreationPresenter >> initializePresenters [

	nameField := self newTextInput placeholder: 'Enter name'.
	cancelButton := self newButton icon: (self iconNamed: #delete).
	submitButton := self newButton icon: (self iconNamed: #glamorousAccept).
	self initializeLayout
]

{ #category : 'initialization' }
MiTagCategoryCreationPresenter >> reset [

	nameField text: ''
]

{ #category : 'initialization' }
MiTagCategoryCreationPresenter >> setModelBeforeInitialization: aTagModel [

	tagModel := aTagModel
]

{ #category : 'initialization' }
MiTagCategoryCreationPresenter >> submit [

	nameField text ifEmpty: [ ^ self ].
	tagModel addCategory: nameField text.
	self owner closeCategoryCreationForm.
	self owner refreshCategoryList
]
