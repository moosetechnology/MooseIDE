"
I am the model of MiDeadCodeBrowser.

Purpose: keep the candidate entities, the available and chosen rules (heuristics), and compute the dead entities among the candidates. I also remove or comment out the dead code in the source files.

Collaborators:
- browser: MiDeadCodeBrowser, which I ask to update its lists;
- the rules, subclasses of MiDeadAbstractRule, applied to each candidate entity;
- MiBulkEditor, which removes or comments the lines of the dead entities (#refactorCode, according to the setting deleteLines);
- the settings (MiDeadCodeSettingsConfiguration).

Invariants:
- #runComputation applies the chosen rules, then the recursion (entities only called by dead entities are dead), and keeps only dead entities that are candidates;
- receiving new entities clears the dead entities;
- #entities answers the candidate entities; #miSelectedEntities answers the selected dead entities (empty if none); #entitiesForActions answers them or, if none, all the dead entities.

Main API:
- #entities: (the candidate entities), #entities, #miSelectedEntities, #entitiesForActions, #miSelectedEntitiess:;
- #availableRules, #chooseRules:, #unchooseRules:, #clearChosenRules;
- #runComputation, #deadEntities, #refactorCode;
- settings: #hasSettings, #currentConfiguration, #updateFromConfiguration:.
"
Class {
	#name : 'MiDeadCodeModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'deadEntities',
		'selectedDeadEntities',
		'chosenRules',
		'availableRules',
		'deleteLines'
	],
	#category : 'MooseIDE-DeadCode-Model',
	#package : 'MooseIDE-DeadCode',
	#tag : 'Model'
}

{ #category : 'accessing' }
MiDeadCodeModel >> addDeadEntity: anEntity [

	deadEntities add: anEntity
]

{ #category : 'actions' }
MiDeadCodeModel >> applyChosenRules: entity [
	"search for a heuristic that could deal with the entity"

	chosenRules do: [ :heuristic |
		(self rule: heuristic handle: entity)
			ifTrue: [ ^self ]
		]
]

{ #category : 'accessing' }
MiDeadCodeModel >> availableRules [

	^availableRules ifNil: [
		availableRules := MiDeadAbstractRule withAllSubclasses
			select: [ :class | class isAbstract not ]
			thenCollect: [ :class | class new ]
	]
]

{ #category : 'actions' }
MiDeadCodeModel >> chooseRules: heuristicCollection [
	"add all of heuristicCollection to the internal list of chosenHeuristics"

	| configuredRules |
	configuredRules := heuristicCollection collect: #whenChosen.
	configuredRules do: [ :rule | rule deadCodeModel: self ].

	chosenRules := (chosenRules union: configuredRules)
		sort: self rulesSortBlock.

	browser updateChosenRules
]

{ #category : 'accessing' }
MiDeadCodeModel >> chosenRules [

	^chosenRules 
]

{ #category : 'accessing - private tests' }
MiDeadCodeModel >> clearChosenRules [

	chosenRules removeAll
]

{ #category : 'actions' }
MiDeadCodeModel >> clearDeadEntities [

	deadEntities removeAll.

	browser updateDeadEntities.
	browser updateToolbar.

]

{ #category : 'settings management' }
MiDeadCodeModel >> currentConfiguration [

	^ MiDeadCodeSettingsConfiguration new
		  deleteLines: deleteLines ;
		  yourself
]

{ #category : 'accessing' }
MiDeadCodeModel >> deadEntities [

	^deadEntities 
]

{ #category : 'settings management' }
MiDeadCodeModel >> defaultConfiguration [

	^ MiDeadCodeSettingsConfiguration new
		deleteLines: false ;
		yourself
]

{ #category : 'accessing' }
MiDeadCodeModel >> entities: aCollection [
	"The received entities are the candidates to be dead"

	super entities: aCollection.
	browser candidateEntities: aCollection.
	browser updateChosenRules.
	self clearDeadEntities
]

{ #category : 'accessing' }
MiDeadCodeModel >> entitiesForActions [
	"The actions work on the selected dead entities or, when none is selected, on all the dead entities (not on the candidate entities, which are #entities)"

	^ self miSelectedEntities ifEmpty: [ deadEntities ]
]

{ #category : 'testing' }
MiDeadCodeModel >> hasSettings [

	^ true
]

{ #category : 'initialization' }
MiDeadCodeModel >> initialize [ 

	super initialize.

	self initializeRules.
	deadEntities := OrderedCollection new.
	selectedDeadEntities := #()
]

{ #category : 'initialization' }
MiDeadCodeModel >> initializeRules [

	chosenRules := OrderedCollection new:
		                    self availableRules size.
	chosenRules addAll:
		(self availableRules select: [ :heuristic |
			 heuristic selectedByDefault ])
]

{ #category : 'initialization' }
MiDeadCodeModel >> initializeSettings [

	deleteLines := false
]

{ #category : 'actions' }
MiDeadCodeModel >> isNewDeadEntity: anEntity [
	"is a newDead if
	 - not already dead
	 - not saved by refutting heuristics
	 - not invoked by a not dead entity"

	(deadEntities includes: anEntity) ifTrue: [ ^ false ].

	chosenRules do: [ :heuristic |
		(heuristic refuteDead and: [ heuristic notDead: anEntity ])
			ifTrue: [ ^false ]
	].

	^(anEntity queryIncoming: FamixTInvocation) opposites
		allSatisfy: [ :invoker | deadEntities includes: invoker ]
]

{ #category : 'accessing' }
MiDeadCodeModel >> miSelectedEntities [
	"The selected dead entities (empty when none is selected)"

	^ selectedDeadEntities
]

{ #category : 'accessing' }
MiDeadCodeModel >> miSelectedEntities: newSelectedDeadEntities [

	selectedDeadEntities := newSelectedDeadEntities 
]

{ #category : 'actions' }
MiDeadCodeModel >> oneRoundRecursion [

	| addedDeads |
	addedDeads := false.

	deadEntities copy do: [ :dead |
		(dead queryOutgoing: FamixTInvocation) opposites do: [ :invoked |
			(self isNewDeadEntity: invoked) ifTrue: [
				self addDeadEntity: invoked.
				addedDeads := true
			]
		]
	].

	^ addedDeads
]

{ #category : 'actions' }
MiDeadCodeModel >> refactorCode [

	| editor |
	editor := MiBulkEditor new.
	deleteLines
		ifTrue: [ editor removeLines ]
		ifFalse: [ editor commentLines ].
	editor runOn: deadEntities.
	
	browser refactoringDone
]

{ #category : 'actions' }
MiDeadCodeModel >> rule: rule handle: entity [
	"returns whether a decision was reached or not + register a dead entity
	 A decision is reached for _refuting_ rules if the entity is not dead
	   and then there is nothing to do (but we do not need to check other rules)
	 A decision is reached for _asserting_ rules, if the entity is dead
	   and then it must be added to the list of dead entities"

	rule refuteDead 
		ifTrue: [ (rule isDead: entity) ifFalse: [ ^true ] ]
		ifFalse: [
			(rule isDead: entity)
				ifTrue: [ self addDeadEntity: entity. ^true ]
		].
	
	^false
]

{ #category : 'actions' }
MiDeadCodeModel >> rulesSortBlock [
	"sorts refuting heuristics before asserting ones.
	 inside these two categories, sort on their names"

	^[ :a :b |
		(a refuteDead = b refuteDead)
			ifTrue: [ a name < b name ]
			ifFalse: [ a refuteDead ]
		]
]

{ #category : 'actions' }
MiDeadCodeModel >> run [
	"First compute all dead entities according to the chosen rules
	 Then compute dead entities only used by already dead entities
	 In the end restrict the result to be within the initial list of candidate (followed) entities"

	self clearDeadEntities.

	"First step"
	self entities do: [ :entity | self applyChosenRules: entity ].

	"Second step: recursion"
	[ self oneRoundRecursion ]
		whileTrue.

	"Third step, filter to candidate entities"
	deadEntities := deadEntities intersection: self entities.

	browser updateDeadEntities.
	browser updateToolbar.

]

{ #category : 'settings management' }
MiDeadCodeModel >> settings [
	"no settings"

]

{ #category : 'actions' }
MiDeadCodeModel >> unchooseRules: rules [
	"remove all #rules from the internal list of chosenRules"

	chosenRules removeAll: rules.
	browser updateChosenRules
]

{ #category : 'settings management' }
MiDeadCodeModel >> updateFromConfiguration: aConfiguration [

	deleteLines := aConfiguration deleteLines
]
