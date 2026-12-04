"
I test that MiDistributionMapModel asks its browser for a confirmation before receiving too many or mixed-kind entities, and keeps its previous entities when declined. I am my own fake browser (#askConfirmation:), so no dialog opens.
"
Class {
	#name : 'MiDistributionMapModelConfirmationTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'model',
		'answer',
		'asked'
	],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'tests' }
MiDistributionMapModelConfirmationTest >> askConfirmation: aString [

	asked := asked + 1.
	^ answer
]

{ #category : 'running' }
MiDistributionMapModelConfirmationTest >> setUp [

	super setUp.
	model := MiDistributionMapModel new.
	model instVarNamed: 'browser' put: self.
	asked := 0.
	answer := false
]

{ #category : 'tests' }
MiDistributionMapModelConfirmationTest >> testEmptyCollectionIsAcceptedWithoutConfirmation [

	model entities: #(  ).
	self assert: model entities isEmpty.
	self assert: asked equals: 0
]

{ #category : 'tests' }
MiDistributionMapModelConfirmationTest >> testMixedKindsConfirmedAreReceived [

	| mixed |
	answer := true.
	mixed := {
		         FamixRepTestClass new.
		         FamixRepTestMethod new }.
	model entities: mixed.
	self assert: model entities equals: mixed.
	self assert: asked equals: 1
]

{ #category : 'tests' }
MiDistributionMapModelConfirmationTest >> testMixedKindsDeclinedKeepsPreviousEntities [

	| previous |
	previous := { FamixRepTestClass new }.
	model entities: previous.
	model entities: {
			FamixRepTestClass new.
			FamixRepTestMethod new }.
	self assert: model entities equals: previous.
	self assert: asked equals: 1
]

{ #category : 'tests' }
MiDistributionMapModelConfirmationTest >> testSameKindIsAcceptedWithoutConfirmation [

	model entities: {
			FamixRepTestClass new.
			FamixRepTestClass new }.
	self assert: model entities size equals: 2.
	self assert: asked equals: 0
]

{ #category : 'tests' }
MiDistributionMapModelConfirmationTest >> testTooManyEntitiesConfirmedAreReceived [

	answer := true.
	model entities: ((1 to: model tooManyEntities + 1) collect: [ :i | FamixRepTestClass new ]).
	self assert: model entities size equals: model tooManyEntities + 1.
	self assert: asked equals: 1
]

{ #category : 'tests' }
MiDistributionMapModelConfirmationTest >> testTooManyEntitiesDeclinedKeepsPreviousEntities [

	model entities: { FamixRepTestClass new }.
	model entities: ((1 to: model tooManyEntities + 1) collect: [ :i | FamixRepTestClass new ]).
	self assert: model entities size equals: 1.
	self assert: asked equals: 1
]
