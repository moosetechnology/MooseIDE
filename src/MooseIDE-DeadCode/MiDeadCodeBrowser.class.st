"
Computes dead methods/functions from an initial list of methods/functions
There are several heurisitcs to find out what are dead entities
The user must:
- first select some heuristics to apply
- then do a ""first run"" (apply the chosen heurisitcs to the list of entities
- this gives a firs tlist of dead entities
- this list can be expanded by running a ""recursion"": any entity only called by a dead entity is also dead

Accepted entities: A list of methods/functions (behavioural entities)
"
Class {
	#name : 'MiDeadCodeBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'lstMethod',
		'lblAllMethods',
		'resultColumn',
		'ruleColumn'
	],
	#category : 'MooseIDE-DeadCode-Browser',
	#package : 'MooseIDE-DeadCode',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiDeadCodeBrowser class >> defaultPreferredExtent [

	^ 900 @ 700
]

{ #category : 'world menu' }
MiDeadCodeBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiDeadCodeBrowser class >> menuIconName [

	^ #mooseDeadCode 
]

{ #category : 'world menu' }
MiDeadCodeBrowser class >> menuItem [

	^#mooseCancel
]

{ #category : 'world menu' }
MiDeadCodeBrowser class >> menuPriority [

	^ self menuMetaToolsPriority + 1
]

{ #category : 'world menu' }
MiDeadCodeBrowser class >> newModel [

	^MiDeadCodeModel new
	 "MiDeadCodeBrowserModelWithCallGraph new"
]

{ #category : 'world menu' }
MiDeadCodeBrowser class >> open [
	<script>
	^ super open
]

{ #category : 'world menu' }
MiDeadCodeBrowser class >> title [
	^'Dead code browser'
]

{ #category : 'testing' }
MiDeadCodeBrowser >> canFollowEntity: anObject [

	^anObject isCollection and:
	[ anObject anySatisfy: [ :entity | entity usesFamixTrait: FamixTWithInvocations ] ]
]

{ #category : 'layout' }
MiDeadCodeBrowser >> candidateEntiesColumnLayout [

	^SpBoxLayout newTopToBottom
		add: lblAllMethods expand: false;
		add: lstMethod ;
		yourself
]

{ #category : 'accessing' }
MiDeadCodeBrowser >> candidateEntities: aCollection [

	lstMethod items: aCollection.
	lblAllMethods label: aCollection size asString , ' entities'
]

{ #category : 'heuristic column' }
MiDeadCodeBrowser >> chosenRules [

	^specModel chosenRules
]

{ #category : 'layout' }
MiDeadCodeBrowser >> defaultLayout [

	^SpPanedLayout newLeftToRight 
		add: self candidateEntiesColumnLayout;
		add: (SpPanedLayout newLeftToRight 
			add: ruleColumn ;
			add: resultColumn ;
			yourself) ;
		positionOfSlider: 0.3 ;
		yourself
]

{ #category : 'actions' }
MiDeadCodeBrowser >> followEntity: anEntity [

	super followEntity: anEntity anyOne mooseModel.
	specModel followEntity: anEntity
]

{ #category : 'initialization' }
MiDeadCodeBrowser >> initializePresenters [

	lstMethod := self newList
		display: #name ;
		sortingBlock: #name ascending.

	lblAllMethods := self newLabel
		label: '0 entities'.

	ruleColumn := self instantiate: MiDeadCodeBrowserRuleColumn.
	resultColumn := self instantiate: MiDeadCodeBrowserResultColumn.
]

{ #category : 'accessing' }
MiDeadCodeBrowser >> miSelectedItem [

	^specModel miSelectedItem 
]

{ #category : 'actions' }
MiDeadCodeBrowser >> refactoringDone [

	resultColumn refactorDone
]

{ #category : 'accessing' }
MiDeadCodeBrowser >> ruleColumn [

	^ruleColumn 
]

{ #category : 'TOREMOVE' }
MiDeadCodeBrowser >> toolbarHeight [

	^self class toolbarHeight
]

{ #category : 'actions' }
MiDeadCodeBrowser >> updateChosenRules [

	ruleColumn chosenRuleItems: specModel chosenRules.
	resultColumn updateChosenRules
]

{ #category : 'actions' }
MiDeadCodeBrowser >> updateDeadEntities [

	resultColumn update
]
