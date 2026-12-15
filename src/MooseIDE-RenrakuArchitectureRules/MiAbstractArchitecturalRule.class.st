"
I am the root of the Renraku rules checking the MooseIDE architectural rules for browsers and models.

Purpose: share the definitions used by all these rules.
- a browser is any class named Mi*Browser in a MooseIDE-* package
- a model is any class named Mi*Model in a MooseIDE-* package
- the model of MiXyzBrowser is MiXyzModel (#modelNameFor:)

Collaborators: MiAbstractBrowser and MiAbstractModel (the roots browsers and models must inherit from); Renraku calls #basicCheck: on each class.

Invariants: my subclasses check classes only (class-side #checksClass), never metaclasses, and belong to the architectural group.

Main API: #isBrowser:, #isModel:, #modelNameFor:; subclasses implement #basicCheck:, and class-side #ruleName, #rationale, #uniqueIdentifierName.
"
Class {
	#name : 'MiAbstractArchitecturalRule',
	#superclass : 'ReAbstractRule',
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'testing - interest' }
MiAbstractArchitecturalRule class >> checksClass [
	^ true
]

{ #category : 'accessing' }
MiAbstractArchitecturalRule class >> groupSelector [
	^ #architecturalGroup
]

{ #category : 'testing' }
MiAbstractArchitecturalRule class >> isAbstract [
	^ self == MiAbstractArchitecturalRule
]

{ #category : 'testing' }
MiAbstractArchitecturalRule >> isBrowser: aClass [
	"A browser is any class named Mi*Browser in a MooseIDE-* package"

	^ (self isMooseIDEClass: aClass) and: [
		  (aClass name beginsWith: 'Mi') and: [ aClass name endsWith: 'Browser' ] ]
]

{ #category : 'testing' }
MiAbstractArchitecturalRule >> isModel: aClass [
	"A model is any class named Mi*Model in a MooseIDE-* package"

	^ (self isMooseIDEClass: aClass) and: [
		  (aClass name beginsWith: 'Mi') and: [ aClass name endsWith: 'Model' ] ]
]

{ #category : 'testing' }
MiAbstractArchitecturalRule >> isMooseIDEClass: aClass [
	"Only instance-side classes of MooseIDE-* packages are subject to the MooseIDE rules"

	^ aClass isMeta not and: [ aClass package name beginsWith: 'MooseIDE-' ]
]

{ #category : 'testing' }
MiAbstractArchitecturalRule >> isTool: aClass [
	"A tool is a browser or a model (see #isBrowser: and #isModel:)"

	^ (self isBrowser: aClass) or: [ self isModel: aClass ]
]

{ #category : 'accessing' }
MiAbstractArchitecturalRule >> modelClassFor: aBrowserClass [
	"The class of the model aBrowserClass creates, read from the source of its class-side #newModel, which is ^ MiXyzModel new.
	Nil when the browser inherits the default #newModel of MiAbstractBrowser: it has no model"

	| newModel |
	newModel := aBrowserClass class lookupSelector: #newModel.
	newModel methodClass = MiAbstractBrowser class ifTrue: [ ^ nil ].
	^ newModel ast statements last value receiver binding value
]
