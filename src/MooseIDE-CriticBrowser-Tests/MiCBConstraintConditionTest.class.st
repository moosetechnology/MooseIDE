"
I test `MiCBConstraintCondition`: a DCL constraint run in a tree of the critic browser. I reuse the fixture of the DCL tests (`DCLAbstractConstraintTest`): the KGB test packages imported in a model, and DCL modules on them (p3, p2p5...).
"
Class {
	#name : 'MiCBConstraintConditionTest',
	#superclass : 'DCLAbstractConstraintTest',
	#category : 'MooseIDE-CriticBrowser-Tests',
	#package : 'MooseIDE-CriticBrowser-Tests'
}

{ #category : 'running' }
MiCBConstraintConditionTest >> runInCriticTree: aCondition [
	"Run aCondition as the critic browser does: in the tree of a root context, on all the entities of the model"

	| root |
	root := FamixCBRootContext new
		        contextFilter: [ :c | c ];
		        yourself.
	root addChild: aCondition.
	root runDownTree: mooseModel entities withCallback: [ ].
	^ aCondition violations
]

{ #category : 'tests' }
MiCBConstraintConditionTest >> testNameIsTheNameOfTheConstraint [

	self
		assert: (MiCBConstraintCondition on: ((p3 cannot invoke: p2p5)
					  name: 'p3 ignores p2p5';
					  yourself)) name
		equals: 'p3 ignores p2p5'
]

{ #category : 'tests' }
MiCBConstraintConditionTest >> testRunInCriticTreeGivesTheViolationsOfTheConstraint [
	"m1p3c6Mtd2 -> m2p5c11InstCreation1
	 m1p3c6Mtd1 -> m1p2c3Mtd3"

	| constraint violations |
	constraint := p3 cannot invoke: p2p5.
	violations := self runInCriticTree: (MiCBConstraintCondition on: constraint).

	self assert: violations size equals: 2.
	self assert: (violations allSatisfy: [ :each | each class = FamixCBViolation ]).
	self
		assertCollection: (violations collect: [ :each | each violatingEntity ])
		hasSameElements: (constraint check collect: [ :each | each violatingEntity ])
]

{ #category : 'tests' }
MiCBConstraintConditionTest >> testSeverityIsErrorByDefault [

	self assert: (MiCBConstraintCondition on: (p3 cannot invoke: p2p5)) severity equals: FamixCBErrorSeverity
]
