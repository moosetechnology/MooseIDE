"
A MiCriticModelTest is a test class for testing the behavior of MiCriticModel
"
Class {
	#name : 'MiCriticModelTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'model',
		'stubEntity',
		'deadEntity',
		'stubCondition',
		'deadCondition',
		'browser'
	],
	#category : 'MooseIDE-CriticBrowser-Tests',
	#package : 'MooseIDE-CriticBrowser-Tests'
}

{ #category : 'removing' }
MiCriticModelTest >> removeAllFromRootContext [

	[ model rootContext children isNotEmpty ] whileTrue: [
		model
			removeChild: model rootContext children anyOne
			fromContext: model rootContext ]
]

{ #category : 'running' }
MiCriticModelTest >> setUp [

	super setUp.
	browser := MiCriticBrowser openForTests: self application.
	model := browser specModel.
	stubCondition := FamixCBCondition
		                 named: 'test1'
		                 on:
		                 (FamixCBScriptQueryHandler on:
			                  '[ :entity | entity isStub ]').
	deadCondition := FamixCBCondition
		                 named: 'test2'
		                 on:
		                 (FamixCBScriptQueryHandler on:
			                  '[ :entity | entity isDead ]').
	model addChild: stubCondition toContext: model rootContext.
	model addChild: deadCondition toContext: model rootContext.
	stubEntity := FamixStMethod named: 'test1'.
	deadEntity := FamixStMethod named: 'test2'.
	stubEntity isStub: true
]

{ #category : 'running' }
MiCriticModelTest >> tearDown [

	browser ifNotNil: [ browser withWindowDo: [ :window | window close ] ].
	super tearDown
]

{ #category : 'tests' }
MiCriticModelTest >> testAddChildToContext [

	self removeAllFromRootContext.
	model addChild: stubCondition toContext: model rootContext. 
	self assert: model ruleComponents size equals: 1.
	self assert: model ruleComponents anyOne equals: stubCondition.
	self assert: model rootContext children anyOne equals: stubCondition
	
]

{ #category : 'tests' }
MiCriticModelTest >> testAddViolationsFor [
	
	self assert: model violations keys size equals: 0.
	stubCondition runOn: { stubEntity. deadEntity }.
	model addViolationsFor: stubCondition.
	self assert: model violations keys size equals: 1.
	self assert: model violations keys anyOne equals: stubCondition
]

{ #category : 'tests' }
MiCriticModelTest >> testContextOf [
	| classes methods classEntity |
	classes := FamixCBContext named: 'Classes' on: '[ :col | col allClasses ]'.
	methods := FamixCBContext named: 'Methods' on: '[ :col | col allMethods ]'.
	model addChild: classes toContext: model rootContext.
	model addChild: methods toContext: model rootContext.
	model addChild: stubCondition toContext: methods.
	
	classEntity := FamixJavaClass named: 'Test'. 
	model entities: { stubEntity. deadEntity. classEntity } asMooseGroup.
	model runAllRules.
	self assertCollection: (model contextOf: model rootContext) hasSameElements: model entities.
	self assertCollection: (model contextOf: classes) hasSameElements: { classEntity }.
	self assertCollection: (model contextOf: stubCondition) hasSameElements: { stubEntity. deadEntity }.
]

{ #category : 'tests' }
MiCriticModelTest >> testCreateHierarchyTree [
	| context tree |
	self removeAllFromRootContext.
	context := FamixCBContext named: 'child context' on: '[ :col | col allClasses ]'. 
	model addChild: stubCondition toContext: model rootContext.
	model addChild: context toContext: model rootContext.
	model addChild: deadCondition toContext: context.
	tree := model createHierarchyTree.
	self assert: tree size equals: 3.
	self assertCollection: tree hasSameElements: { 0. 0. 2 }
]

{ #category : 'tests' }
MiCriticModelTest >> testDeleteRuleComponent [
	self assert: model rootContext children size equals: 2.
	model deleteRuleComponent: stubCondition.
	self assert: model rootContext children size equals: 1.
	self assert: model rootContext children anyOne equals: deadCondition
]

{ #category : 'tests' }
MiCriticModelTest >> testGetAllViolations [
	model entities: { stubEntity. deadEntity } asMooseGroup.
	model runAllRules.
	self assert: model getAllViolations class equals: FamixCBViolationGroup.
	self assertCollection: model getAllViolations allEntities includesAll: { stubEntity. deadEntity }  
	
]

{ #category : 'tests' }
MiCriticModelTest >> testHasBeenEdited [

	model entities: { stubEntity } asMooseGroup.
	model runAllRules.
	self assert: (model violations includesKey: stubCondition) equals: true.
	self assert: model rootContext children anyOne name equals: 'test1'.
	
	stubCondition name: 'test édité'.
	model hasBeenEdited: stubCondition.
	self assert: (model violations includesKey: stubCondition) equals: false.
	self assert: model rootContext children anyOne name equals: 'test édité'
]

{ #category : 'tests' }
MiCriticModelTest >> testRemoveBranchFromRuleComponents [

	| context |
	self removeAllFromRootContext.
	context := FamixCBContext
		           named: 'child context'
		           on: '[ :col | col allClasses ]'.
	model addChild: stubCondition toContext: model rootContext.
	model addChild: context toContext: model rootContext.
	model addChild: deadCondition toContext: context.
	self assert: model ruleComponents size equals: 3.
	model removeBranchFromRuleComponents: context.
	self assert: model ruleComponents size equals: 1.
	self assert: model ruleComponents anyOne equals: stubCondition
]

{ #category : 'tests' }
MiCriticModelTest >> testRemoveChildFromContext [

	model removeChild: stubCondition fromContext: model rootContext.
	self assert: model ruleComponents size equals: 1.
	self assert: model rootContext children size equals: 1.
	self assert: model rootContext children anyOne equals: deadCondition.
]

{ #category : 'tests' }
MiCriticModelTest >> testRemoveRuleViolations [
	self assert: (model violations includesKey: stubCondition) equals: false.
	model entities: { } asMooseGroup.
	model runAllRules.
	self assert: (model violations includesKey: stubCondition) equals: true.
	model removeRuleViolations: stubCondition.
	self assert: (model violations includesKey: stubCondition) equals: false.
	
]

{ #category : 'tests' }
MiCriticModelTest >> testRun [	
	model entities: { stubEntity. deadEntity } asMooseGroup.
	model runAllRules.
	self assert: model violations size equals: 2.
	self assertCollection: ((model violationsOf: stubCondition) allEntities) includesAll: {stubEntity}.
	self assertCollection: ((model violationsOf: deadCondition) allEntities) includesAll: { stubEntity. deadEntity }.
	
]

{ #category : 'tests' }
MiCriticModelTest >> testRunCondition [
	
	self assert: model violations keys size equals: 0.
	model runCondition: stubCondition.
	self assert: model violations keys size equals: 1.
	self assert: model violations keys anyOne equals: stubCondition
]

{ #category : 'tests' }
MiCriticModelTest >> testSetEntities [
	| entityA entityB group |
	entityA := FamixStMethod new. 
	entityA name: 'a'.
	entityB := FamixStMethod new.
	entityB name: 'b'.
	group := MooseGroup new.
	group add: entityB; add: entityA.
	
	model entities: entityA.
	self assertCollection: (model entities) includesAll: {entityA}.
	self assert: model entities class equals: MooseGroup.
	
	model entities: group.
	self assertCollection: (model entities) includesAll: group.
	self assert: model entities class equals: group class
	
]

{ #category : 'tests' }
MiCriticModelTest >> testSetOutput [
	| entityA |
	entityA := FamixStMethod new. 
	entityA name: 'a'.
	
	model entities: entityA.
	
	self assert: (model entities at:1) equals: entityA.
	self assert: model entities class equals: MooseGroup
]

{ #category : 'tests' }
MiCriticModelTest >> testViolationsOf [
	model entities: { stubEntity. deadEntity } asMooseGroup.
	model runAllRules.
	self assert: (model violationsOf: stubCondition) class equals: FamixCBViolationGroup.
	self assertCollection: (model violationsOf: stubCondition) allEntities hasSameElements: { stubEntity }
]
