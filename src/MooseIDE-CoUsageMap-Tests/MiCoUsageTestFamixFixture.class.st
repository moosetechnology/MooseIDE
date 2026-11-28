"
I am a test fixture for the co-usage map: a FamixStModel prebuilt with 6 variables/attributes, 5 methods, and some accesses and an invocation between them:
- method1 -> att1 (three times)
- method1 -> var2
- method3 -> var2
- method3 -> att3
- method3 -> att4
- method3 -> att5
- method4 -> att6 (twice)
- method5 -> att6
method2 accesses nothing, but invokes method5.

Collaborators: the co-usage map tests, which use my methods and attributes as container and used entities.

Invariants: I cannot be imported from a file (class-side #canBeImportedFromFile answers false); all my content is created in #initialize.

Main API: #method1 to #method5, #att1, #att3 to #att6, #var2 answer the corresponding entities.
"
Class {
	#name : 'MiCoUsageTestFamixFixture',
	#superclass : 'FamixStModel',
	#category : 'MooseIDE-CoUsageMap-Tests-Resource',
	#package : 'MooseIDE-CoUsageMap-Tests',
	#tag : 'Resource'
}

{ #category : 'testing' }
MiCoUsageTestFamixFixture class >> canBeImportedFromFile [

	^ false
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> att1 [

	^self entityNamed: 'att1'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> att3 [

	^self entityNamed: 'att3'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> att4 [

	^self entityNamed: 'att4'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> att5 [

	^self entityNamed: 'att5'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> att6 [

	^self entityNamed: 'att6'
]

{ #category : 'initialization' }
MiCoUsageTestFamixFixture >> initialize [

	super initialize.
	self name: 'Test model for CoUsageMap'.
	self metamodel: FamixStModel metamodel.
	self initializeAttributes.
	self initializeMethods.
	self initializeAccesses
]

{ #category : 'initialization' }
MiCoUsageTestFamixFixture >> initializeAccesses [


	self newAccess accessor: self method1 ; variable: self att1.
	self newAccess accessor: self method1 ; variable: self att1.
	self newAccess accessor: self method1 ; variable: self att1.
	self newAccess accessor: self method1 ; variable: self var2.

	self newInvocation sender: self method2 ; candidates: {self method5}.
	
	self newAccess accessor: self method3 ; variable: self var2.
	self newAccess accessor: self method3 ; variable: self att3.
	self newAccess accessor: self method3 ; variable: self att4.
	self newAccess accessor: self method3 ; variable: self att5.

	self newAccess accessor: self method4 ; variable: self att6.
	self newAccess accessor: self method4 ; variable: self att6.

	self newAccess accessor: self method5 ; variable: self att6.
]

{ #category : 'initialization' }
MiCoUsageTestFamixFixture >> initializeAttributes [

	self newAttributeNamed: 'att1'.
	self newLocalVariableNamed: 'var2'.
	self newAttributeNamed: 'att3'.
	self newAttributeNamed: 'att4'.
	self newAttributeNamed: 'att5'.
	self newAttributeNamed: 'att6'
]

{ #category : 'initialization' }
MiCoUsageTestFamixFixture >> initializeMethods [

	self newMethodNamed: 'method1'.
	self newMethodNamed: 'method2'.
	self newMethodNamed: 'method3'.
	self newMethodNamed: 'method4'.
	(self newMethodNamed: 'method5') beGetter
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> method1 [

	^self entityNamed: 'method1'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> method2 [

	^self entityNamed: 'method2'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> method3 [

	^self entityNamed: 'method3'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> method4 [

	^self entityNamed: 'method4'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> method5 [

	^self entityNamed: 'method5'
]

{ #category : 'accessing' }
MiCoUsageTestFamixFixture >> var2 [

	^self entityNamed: 'var2'
]
