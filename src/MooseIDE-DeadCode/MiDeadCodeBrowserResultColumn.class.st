"
A class to implement the right column (results) of the DeadCodeBrowser
"
Class {
	#name : 'MiDeadCodeBrowserResultColumn',
	#superclass : 'SpPresenter',
	#instVars : [
		'lstDeadMethods',
		'lblDeadMethods',
		'btnRun',
		'btnClear',
		'btnRefactor'
	],
	#category : 'MooseIDE-DeadCode-Browser',
	#package : 'MooseIDE-DeadCode',
	#tag : 'Browser'
}

{ #category : 'initialization' }
MiDeadCodeBrowserResultColumn >> connectPresenters [

	lstDeadMethods
		whenModelChangedDo: [ :new :old :evt | lstDeadMethods unselectAll ] ;
		whenSelectionChangedDo: [ self specModel miSelectedEntities: lstDeadMethods selectedItems ].

	btnRun action: [ self specModel runComputation].

	btnClear action: [ self specModel clearDeads].

	btnRefactor action: [ self specModel refactorCode]
]

{ #category : 'layout' }
MiDeadCodeBrowserResultColumn >> defaultLayout [

	^SpBoxLayout newTopToBottom
		add: (SpBoxLayout newLeftToRight
			add: btnRun ;
			add: btnClear ;
			add: btnRefactor ;
			yourself)
		height: self toolbarHeight ;
		add: lblDeadMethods height: self toolbarHeight ;
		add: lstDeadMethods expand: true ;
		yourself
]

{ #category : 'initialization' }
MiDeadCodeBrowserResultColumn >> initializePresenters [

	lstDeadMethods := self newList
		beMultipleSelection ;
		display: #mooseName ;
		sortingBlock: #mooseName ascending.

	btnRun := self newButton
		label: 'Run' ;
		enabled: false.

	btnClear := self newButton
		label: 'Clear'.

	btnRefactor := self newButton
		label: 'Refactor' ;
		enabled: false.

	lblDeadMethods := self newLabel
		label: '0 dead entities'
]

{ #category : 'actions' }
MiDeadCodeBrowserResultColumn >> refactorDone [

	lblDeadMethods label: (lblDeadMethods label , ' -- removed from code').

	btnRun enabled: false.
	btnRefactor enabled: false
]

{ #category : 'accessing' }
MiDeadCodeBrowserResultColumn >> specModel [ 

	^owner specModel
]

{ #category : 'TOREMOVE' }
MiDeadCodeBrowserResultColumn >> toolbarHeight [

	^self class toolbarHeight
]

{ #category : 'actions' }
MiDeadCodeBrowserResultColumn >> update [

	| deads |
	deads := self specModel deadEntities.
	lstDeadMethods items: deads.
	lblDeadMethods label: deads size asString , ' dead entities'.

	btnRun enabled: (self specModel chosenRules isNotEmpty).
	btnRefactor enabled: (self specModel deadEntities isNotEmpty)
]

{ #category : 'actions' }
MiDeadCodeBrowserResultColumn >> updateChosenRules [

	btnRun enabled: (self specModel chosenRules isNotEmpty)
]
