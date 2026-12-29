Class {
	#name : 'MiCoInnerEntitiesAttributeAccessExtractorTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'mooseModel',
		'extractor'
	],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> setUp [
	super setUp.

	mooseModel := MiCoUsageTestFamixFixture new.
	extractor := MiCoInnerEntitiesAttributeAccessExtractor new
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testAttributeAccessorInvocationsNone [

	self assert: (extractor attributeAccessorInvocations: mooseModel method5) size equals: 0
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testAttributeAccessorInvocationsOne [

	self assert: (extractor attributeAccessorInvocations: mooseModel method2) size equals: 1.

	self
		assertCollection: (extractor attributeAccessorInvocations: mooseModel method2)
		hasSameElements: { mooseModel att6 }.
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testDirectAttributeAccessesMultipleAccesses [

	self assert: (extractor directAttributeAccesses: mooseModel method1) size equals: 3.

	self
		assertCollection: (extractor directAttributeAccesses: mooseModel method1)
		hasSameElements: { mooseModel att1 . mooseModel att1 . mooseModel att1 }.
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testDirectAttributeAccessesMultipleAttributes [

	self assert: (extractor directAttributeAccesses: mooseModel method3) size equals: 3.

	self
		assertCollection: (extractor directAttributeAccesses: mooseModel method3)
		hasSameElements: { mooseModel att3 . mooseModel att4 . mooseModel att5 }.
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testDirectAttributeAccessesNoCandidate [

	mooseModel newAccess accessor: mooseModel method2.

	self assertEmpty: (extractor directAttributeAccesses: mooseModel method2)
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testDirectAttributeAccessesNone [

	self assert: (extractor directAttributeAccesses: mooseModel method2) size equals: 0
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testDirectAttributeAccessesSeveralCandidates [

	mooseModel newAccess
		accessor: mooseModel method2;
		candidates: {
			mooseModel att3.
			mooseModel var2.
			mooseModel att4 }.

	self assertCollection: (extractor directAttributeAccesses: mooseModel method2) hasSameElements: {
		mooseModel att3.
		mooseModel att4 }
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testInnerEntitiesFor [

	self
		assertCollection: (extractor innerEntitiesFor: mooseModel method2)
		hasSameElements: { mooseModel att6 }.

	self
		assertCollection: (extractor innerEntitiesFor: mooseModel method3)
		hasSameElements: { mooseModel att3 . mooseModel att4 . mooseModel att5 }.
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testInnerEntitiesForAttribute [

	self assertEmpty: (extractor innerEntitiesFor: mooseModel att1)
]

{ #category : 'tests' }
MiCoInnerEntitiesAttributeAccessExtractorTest >> testInnerEntitiesForClass [

	| class |
	class := mooseModel newClassNamed: 'aClass'.
	class
		addMethod: mooseModel method1;
		addMethod: mooseModel method2;
		addMethod: mooseModel method4.

	self assert: (extractor innerEntitiesFor: class) asBag equals: {
		mooseModel att1.
		mooseModel att1.
		mooseModel att1.
		mooseModel att6.
		mooseModel att6.
		mooseModel att6 } asBag
]
