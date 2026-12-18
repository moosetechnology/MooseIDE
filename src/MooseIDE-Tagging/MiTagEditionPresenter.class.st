"
Purpose: presenter to edit an existing tag (name, description, color, category, query).
Collaborators: MiTagBrowser (opens it through #editTag:), MiTagModel (updates the tag).
Invariants: inherits from MiTagAbstractPresenter; the title is Edit tag.
Main API: #title, #submit.
"
Class {
	#name : 'MiTagEditionPresenter',
	#superclass : 'MiTagAbstractPresenter',
	#category : 'MooseIDE-Tagging-Browser',
	#package : 'MooseIDE-Tagging',
	#tag : 'Browser'
}

{ #category : 'initialization' }
MiTagEditionPresenter >> checkFormInputs [

	
	self specModel currentTag isIntent ifFalse: [
		(self specModel tagNamed: nameField text) ifNotNil: [ :tag |
			self specModel currentTag = tag ifFalse: [
				| popup |
				(popup := self newPopover)
					addStyle: 'error';
					relativeTo: nameField;
					bePositionRight;
					presenter: (SpPresenter new
							 layout: (SpBoxLayout newTopToBottom
									  borderWidth: 2;
									  spacing: 0;
									  add: (self newLabel label: 'Name already exists');
									  yourself);
							 yourself);
					popup.
				^ false ] ] ].
	

	^ super checkFormInputs 
]

{ #category : 'accessing' }
MiTagEditionPresenter >> fillFormWithTag: aTag [

	aTag ifNil: [ ^ self ].
	aTag isIntent
		ifTrue: [ self setDynamicTag: aTag ]
		ifFalse: [ self setTag: aTag ].
	
]

{ #category : 'accessing' }
MiTagEditionPresenter >> fillWithCurrentTag [

	self fillFormWithTag: self specModel currentTag
]

{ #category : 'initialization' }
MiTagEditionPresenter >> initializeFormLayout [

	^ self formLayout 
]

{ #category : 'initialization' }
MiTagEditionPresenter >> initializePresenters [

	super initializePresenters.

	submitButton label: 'Save'.
	extentButton hide.
	intentButton hide.
]

{ #category : 'initialization' }
MiTagEditionPresenter >> isIntentSubmit [

	self specModel
		editCurrentDynamicTag: nameField text
		description: descriptionField text
		color: colorPicker color
		category: categorySelection selectedItem
		query: queryList selectedItem
]

{ #category : 'initialization' }
MiTagEditionPresenter >> notIntentSubmit [

	self specModel
		editCurrentTag: nameField text
		description: descriptionField text
		color: colorPicker color
		category: categorySelection selectedItem
]

{ #category : 'accessing' }
MiTagEditionPresenter >> setDynamicTag: aTag [

	self setIntentForm.
	aTag name ifNotNil: [ :name | nameField text: name ].
	aTag description ifNotNil: [ :desc | descriptionField text: desc ].
	aTag color ifNotNil: [ :color | colorPicker setColor: color ].
	aTag category ifNotNil: [
		categorySelection selectItem: aTag category ].
	aTag query ifNotNil: [
		(queryList items includes: aTag query) ifFalse: [
			queryList items: queryList items , { aTag query } ].
		queryList startWithSelection selectItem: aTag query ]
]

{ #category : 'accessing' }
MiTagEditionPresenter >> setTag: aTag [

	self setExtentForm.
	aTag name ifNotNil: [ :name | nameField text: name ].
	aTag description ifNotNil: [ :desc | descriptionField text: desc ].
	aTag color ifNotNil: [ :color | colorPicker setColor: color ].
	aTag categories ifNotEmpty: [ 
		categorySelection selectItem: aTag categories first ]
]

{ #category : 'initialization' }
MiTagEditionPresenter >> submit [

	self checkFormInputs ifFalse: [ ^ self ].

	self specModel currentTag isIntent
		ifTrue: [ self isIntentSubmit ]
		ifFalse: [ self notIntentSubmit ].

	tagBrowser refreshTagList.
	self close
]

{ #category : 'accessing' }
MiTagEditionPresenter >> title [

	^ 'Edit tag'
]
