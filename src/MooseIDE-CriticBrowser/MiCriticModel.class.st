"
I am the model of MiCriticBrowser.

Purpose: keep the entities to check, the rules (organized in a tree of contexts, from a root context), and the violations found by running the rules on the entities.

Collaborators:
- browser: MiCriticBrowser, whose status label I update while running the rules;
- rootContext and rules: the tree of rules (contexts and conditions);
- the violations, each linking a violating entity to the violated rule.

Invariants:
- #entities: converts the received entities into a MooseGroup and resets the results;
- #selectedEntities (#selectedEntities: wraps a single entity in a collection) holds the entities selected in the entities list (the browser reports them), and #miSelectedEntities answers them, nothing else;
- #violatingEntities answers the violating entities of the selected rule, or of all the rules when none is selected; #entitiesForActions answers them or, if empty, #miSelectedEntities or, if empty, all #entities.

Main API:
- #entities:, #entities, #miSelectedEntities, #entitiesForActions;
- #addChildToRootContext:, #addChild:toContext:, #removeChild:fromContext:, #deleteRule:;
- #runAllRules, #runCondition:, #resetResults;
- #getAllViolations, #violationsOf:, #selectedRule, #selectedRule:.
"
Class {
	#name : 'MiCriticModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'rootContext',
		'violations',
		'selectedRule',
		'rules'
	],
	#category : 'MooseIDE-CriticBrowser-Model',
	#package : 'MooseIDE-CriticBrowser',
	#tag : 'Model'
}

{ #category : 'adding' }
MiCriticModel >> addChild: aRule [

	selectedRule isCBCondition ifTrue: [ ^ self ].

	selectedRule addChild: aRule.
	rules add: aRule.
	browser updateRulesTree
]

{ #category : 'adding' }
MiCriticModel >> addChild: aRule toContext: aContext [

	(aContext = rootContext or: [ rules includes: aContext ]) 
		ifFalse: [ ^ self ].
	aContext addChild: aRule.
	rules add: aRule.
	browser updateRulesTree
]

{ #category : 'adding' }
MiCriticModel >> addChildToRootContext: aRule [
	rootContext addChild: aRule.
	rules add: aRule
	
]

{ #category : 'adding' }
MiCriticModel >> addViolationsFor: aCondition [

	violations
		at: aCondition
		put: aCondition violations asMooseSpecializedGroup
]

{ #category : 'accessing' }
MiCriticModel >> contextOf: aRule [

	^ (aRule class includesBehavior: FamixCBContext)
		  ifTrue: [ aRule entities ifNil: [ entities ] ]
		  ifFalse: [ self contextOf: aRule parent ]
]

{ #category : 'running' }
MiCriticModel >> createHierarchyTree [
"creates a list with the index of the parent of each rule in the rules
 used to export the rules (and represents the hierarchy)"
	^ rules collect: [ :el | rules indexOf: el parent ]
]

{ #category : 'removing' }
MiCriticModel >> deleteRule: aRule [

	self removeChild: aRule fromContext: aRule parent
]

{ #category : 'accessing' }
MiCriticModel >> entities: aCollection [

	super entities: aCollection asMooseGroup.
	self resetResults
]

{ #category : 'accessing' }
MiCriticModel >> entitiesForActions [
	"The entities violating the selected rule (or any rule), else the entities selected in the list of entities, else all the received entities"

	^ self violatingEntities ifEmpty: [ self miSelectedEntities ifEmpty: [ self entities ] ]
]

{ #category : 'accessing' }
MiCriticModel >> getAllViolations [
"returns violations of every rule"
	| result |
	result := FamixCBViolationGroup new.
	violations do: [ :each | result addAll: each ].
	^ result
]

{ #category : 'testing' }
MiCriticModel >> hasBeenEdited: aRule [
	self removeRuleViolations: aRule.
	aRule resetExecutionOfTree.
	browser updateRulesTree.
	browser updateResultList: self getAllViolations
]

{ #category : 'initialization' }
MiCriticModel >> initialize [ 

	super initialize.
	entities := MooseGroup new.
	rootContext := (FamixCBRootContext named: 'Root context (all entities)' on: '[ :col | col ]').
	rules := OrderedCollection new.
	violations := Dictionary new
]

{ #category : 'accessing' }
MiCriticModel >> miSelectedEntities [
	"The entities selected in the list of entities of the browser (empty when none is selected)"

	^ selectedEntities
]

{ #category : 'removing' }
MiCriticModel >> removeBranchFromRules: aRule [

	rules remove: aRule ifAbsent: [  ].
	aRule class = FamixCBContext ifTrue: [
		aRule children do: [ :child |
			self removeBranchFromRules: child ] ]
]

{ #category : 'adding' }
MiCriticModel >> removeChild: aRule fromContext: aContext [

	(aContext = rootContext or: [ rules includes: aContext ])
		ifFalse: [ ^ self ].
	aRule removeSelfFromTree.
	self removeBranchFromRules: aRule.
	self removeRuleViolations: aRule
]

{ #category : 'removing' }
MiCriticModel >> removeRuleViolations: aRule [

	aRule class = FamixCBContext
		ifTrue: [ aRule children do: [ :child | self removeRuleViolations: child ] ]
		ifFalse: [ violations removeKey: aRule ifAbsent: [  ] ] 
]

{ #category : 'removing' }
MiCriticModel >> resetResults [
	rootContext resetExecutionOfTree.
	violations := Dictionary new
]

{ #category : 'accessing' }
MiCriticModel >> rootContext [
	^ rootContext
]

{ #category : 'accessing - tests' }
MiCriticModel >> rules [
"used for testing purposes, do not access outside of tests"
	^ rules
]

{ #category : 'running' }
MiCriticModel >> runAllRules [

	rootContext runDownTree: entities withCallback: [ :aName |
		self browser updateStatusLabel: 'Running critic ' , aName , '.' ].
	violations := rootContext getAllViolations
]

{ #category : 'running' }
MiCriticModel >> runCondition: aCondition [
	aCondition runUpTree: entities.
	self addViolationsFor: aCondition
	
	
]

{ #category : 'accessing' }
MiCriticModel >> selectedEntities: anEntityOrCollection [
	"The entities list of the browser selects a group or a single entity (a leaf): keep always a collection"

	super selectedEntities: (anEntityOrCollection isCollection
			 ifTrue: [ anEntityOrCollection ]
			 ifFalse: [ { anEntityOrCollection } ])
]

{ #category : 'accessing' }
MiCriticModel >> selectedRule [

	^ selectedRule
]

{ #category : 'accessing' }
MiCriticModel >> selectedRule: anObject [

	selectedRule := anObject
]

{ #category : 'accessing' }
MiCriticModel >> violatingEntities [
	"The entities violating the selected rule, or any rule when none is selected"

	^ (selectedRule ifNil: [ self getAllViolations ] ifNotNil: [ :rule | self violationsOf: rule ]) collect:
		  #violatingEntity
]

{ #category : 'accessing' }
MiCriticModel >> violations [

	^ violations
]

{ #category : 'accessing' }
MiCriticModel >> violationsOf: aRule [
	"Returns violations for a given condition or childs of the selected context"

	^ (self violationsOf: aRule in: MooseGroup new) specialize
]

{ #category : 'accessing' }
MiCriticModel >> violationsOf: aRule in: aMooseGroup [
	"returns violations for a given condition or childs of the selected context"

	aRule isCBContext
		ifTrue: [
			aRule children do: [ :child |
				self violationsOf: child in: aMooseGroup ] ]
		ifFalse: [
			aMooseGroup addAll:
				(self violations at: aRule ifAbsent: [ MooseGroup new ]) ].
	^ aMooseGroup
]
