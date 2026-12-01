"
Computes dead methods/functions from an initial list of methods/functions. There are several heuristics (rules) to find out what the dead entities are.

The user must:
- first select some rules to apply;
- then do a ""first run"" (apply the chosen rules to the list of entities); this gives a first list of dead entities;
- this list is expanded by a ""recursion"": any entity only called by dead entities is also dead.
The dead code can then be removed or commented out in the source files.

Accepted entities: a collection of entities, some of which have invocations (behavioral entities: methods, functions).
Highlight: none.
Propagate: the selected dead entities or, if none, all the dead entities (MiDeadCodeModel>>#entitiesForActions).

Collaborators:
- MiDeadCodeModel, my model, keeps the candidate entities, the chosen rules and the dead entities, and runs the computation;
- lstMethod, the list of candidate entities;
- ruleColumn (MiDeadCodeBrowserRuleColumn) to choose the rules, and resultColumn (MiDeadCodeBrowserResultColumn) to show the dead entities.

Invariants:
- the window title shows the Moose model of the received entities.
- #miSelectedItem is not overridden: it is delegated to my model, which holds the selection.

Main API:
- class side: #open, #newModel;
- #followEntities:, #canFollowEntity:;
- #candidateEntities:, #updateChosenRules, #updateDeadEntities, #refactoringDone: called by the model.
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

{ #category : 'accessing' }
MiDeadCodeBrowser >> windowTitleFor: someEntities [
	"The title names the Moose model of the candidate entities"

	^ super windowTitleFor: (someEntities
			   ifEmpty: [ someEntities ]
			   ifNotEmpty: [ someEntities anyOne mooseModel ])
]
