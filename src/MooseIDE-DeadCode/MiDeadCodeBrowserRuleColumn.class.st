Class {
	#name : 'MiDeadCodeBrowserRuleColumn',
	#superclass : 'SpPresenter',
	#instVars : [
		'lstChosenRules',
		'lstOfferedRules',
		'btnChooseRules',
		'btnRejectRules'
	],
	#category : 'MooseIDE-DeadCode-Browser',
	#package : 'MooseIDE-DeadCode',
	#tag : 'Browser'
}

{ #category : 'private' }
MiDeadCodeBrowserRuleColumn >> childrenInOfferedRuleTree: item [

	^item isAssociation
		ifTrue: [ item value ]
		ifFalse: [ #() ]
]

{ #category : 'private' }
MiDeadCodeBrowserRuleColumn >> chosenRuleItems: aCollection [

	lstChosenRules items: (aCollection
		collect: [:rule | MiDeadRulePresenter withRule: rule])
]

{ #category : 'as yet unclassified' }
MiDeadCodeBrowserRuleColumn >> chosenRulesSelected [

	^lstChosenRules selectedItems
		collect: #rule

]

{ #category : 'initialization' }
MiDeadCodeBrowserRuleColumn >> connectPresenters [

	btnChooseRules action: [
		self specModel chooseRules: self offeredRulesSelected.
		self resetSelection
	].

	btnRejectRules action: [
		self specModel unchooseRules: self chosenRulesSelected.
		self resetSelection
	].

]

{ #category : 'layout' }
MiDeadCodeBrowserRuleColumn >> defaultLayout [

	^SpBoxLayout newTopToBottom
		add: 'Available heuristics' expand: false ;
		add: lstOfferedRules expand: true ;
		add: (SpBoxLayout newLeftToRight
			add: btnChooseRules ;
			add: btnRejectRules ;
			yourself)
		height: self toolbarHeight ;
		add: 'Selected heuristics' expand: false ;
		add: lstChosenRules expand: true ;
		yourself
]

{ #category : 'initialization' }
MiDeadCodeBrowserRuleColumn >> initializeChosenRuleList [

	lstChosenRules := self newList
		beMultipleSelection ;
		display: #label ;
		sortingBlock: [ :a :b |a label < b label ] ;
		items: self itemsForChosenRuleList 
]

{ #category : 'initialization' }
MiDeadCodeBrowserRuleColumn >> initializeOfferedRuleTree [

	lstOfferedRules := self newTreeListView
		beMultipleSelection ;
		setup: [ :aPresenter | aPresenter instantiate: MiDeadRulePresenter ] ;
		bind: [ :aPresenter :anObject | aPresenter rule: anObject ] ;
		children: [ :item | self childrenInOfferedRuleTree: item ] ;
		roots: self itemsForOfferedRuleTree ;
		yourself
]

{ #category : 'initialization' }
MiDeadCodeBrowserRuleColumn >> initializePresenters [

	self initializeOfferedRuleTree.
	self initializeChosenRuleList.

	btnChooseRules := self newButton
		icon: (self iconNamed: #mooseDown) ;
		help: 'Select heuristics'.

	btnRejectRules := self newButton
		icon: (self iconNamed: #mooseTrash) ;
		help: 'De-select heuristics'.

]

{ #category : 'private' }
MiDeadCodeBrowserRuleColumn >> itemsForChosenRuleList [

	^self specModel chosenRules
			collect: [:heuristic | MiDeadRulePresenter withRule: heuristic]
]

{ #category : 'private' }
MiDeadCodeBrowserRuleColumn >> itemsForOfferedRuleTree [
	"returns a list of items for the tree of rules.
	 An item is either an association (group->rules) or a single rule"

	^(self specModel availableRules groupedBy: #ruleGroup)
		associations collect: [ :association |
			 association key isString
				ifTrue: [ association ]
				ifFalse: [ association key ]
		]
]

{ #category : 'private' }
MiDeadCodeBrowserRuleColumn >> offeredRulesSelected [

	^lstOfferedRules selectedItems
		flatCollectAsSet: [  :item |
			item isAssociation
				ifTrue: [ item value ]
				ifFalse: [ { item } ] ]
]

{ #category : 'actions' }
MiDeadCodeBrowserRuleColumn >> resetSelection [

	lstOfferedRules unselectAll.
	lstChosenRules unselectAll 
]

{ #category : 'accessing' }
MiDeadCodeBrowserRuleColumn >> specModel [ 

	^owner specModel
]

{ #category : 'TOREMOVE' }
MiDeadCodeBrowserRuleColumn >> toolbarHeight [

	^self class toolbarHeight
]
