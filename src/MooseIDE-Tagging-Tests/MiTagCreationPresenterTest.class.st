"
Tests of MiTagCreationPresenter, opened through MiTagBrowser>>createTag.
"
Class {
	#name : 'MiTagCreationPresenterTest',
	#superclass : 'MiTagPresenterTest',
	#instVars : [
		'creationForm'
	],
	#category : 'MooseIDE-Tagging-Tests',
	#package : 'MooseIDE-Tagging-Tests'
}

{ #category : 'helpers' }
MiTagCreationPresenterTest >> presenterClass [

	^ MiTagCreationPresenter 
]

{ #category : 'helpers' }
MiTagCreationPresenterTest >> presenterOwner [

	^ browser
]

{ #category : 'running' }
MiTagCreationPresenterTest >> setUp [

	super setUp.
	creationForm := browser createTag
]

{ #category : 'running' }
MiTagCreationPresenterTest >> tearDown [

	creationForm close.

	super tearDown 
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testCancelTagCreation [

	self assert: creationForm isDisplayed.
	self assert: browser specModel allTags size equals: 0.

	creationForm cancelButton click.

	self deny: creationForm isDisplayed.
	self assert: browser specModel allTags size equals: 0.

]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testCategoryDropListContainsCategories [

	self
		createCategory: 'Category001';
		createCategory: 'Category002';
		createCategory: 'Category003'.
	creationForm updateCategories.
	self assert: creationForm categorySelection items size equals: 4
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testExtentTagDefault [

	self assert: creationForm extentButton state equals: true.
	self deny: creationForm queryListLabeled isVisible
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testIsConsumerOfFQAbstractQuery [

	self skip: #TODO.

	self assert:
		((browser application consumersOf: FQAbstractQuery) anySatisfy: [ :elt | 
			 elt = creationForm ])
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testQueryDropListFetchQueriesFromQueriesProducer [

	| mockProducer query |
	mockProducer := Mock named: 'producer'.
	browser application
		registerProducer: mockProducer
		for: FQAbstractQuery.
	query := FQBooleanQuery new property: #isAbstract.
	(mockProducer stub itemsFor: FQAbstractQuery) willReturn: { query }.

	creationForm updateQueryList.

	self assert: (creationForm queryList items anySatisfy: [ :q |  (q class = query class) and: [ q property = query property ] ])
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testSetExtentTag [

	self deny: creationForm intentButton state.
	
	creationForm extentButton click.
	creationForm extentButton action value.  "this should be triggered by clicking on the button but it does seem to work :-("
	
	self deny: creationForm intentButton state.
	self assert: creationForm extentButton state.
	self deny: creationForm queryListLabeled isVisible
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testSetIntentTag [

	self deny: creationForm intentButton state.
	
	creationForm intentButton click.
	creationForm intentButton action value.  "this should be triggered by clicking on the button but it does seem to work :-("
	
	self assert: creationForm intentButton state.
	self deny: creationForm extentButton state.
	self assert: creationForm queryListLabeled isVisible
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testShouldNotSubmitWithoutName [

	creationForm submit.

	self assert: creationForm isDisplayed 
]

{ #category : 'tests' }
MiTagCreationPresenterTest >> testSubmitCreatesATag [

	self assert: browser specModel allTags size equals: 0.

	creationForm nameField text: 'Tag001'.
	creationForm submitButton click.

	self assert: browser specModel allTags size equals: 1.
	self assert: browser specModel allTags anyOne name equals: 'Tag001'
]
