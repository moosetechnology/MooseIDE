"
I am the abstract superclass of the rules checking how every concrete MooseIDE model implements a selector of MiAbstractModel (#requiredSelector): by default, that it implements it when MiAbstractModel declares it as subclassResponsibility (the model keeps the selected entities); MiModelKeepsDisplayedEntitiesRule (the model keeps the displayed entities) checks instead that #entities is not overridden.

Collaborators: MiAbstractModel; definitions inherited from MiAbstractArchitecturalRule; my subclasses MiModelKeepsDisplayedEntitiesRule (the model keeps the displayed entities, #entities) and MiModelKeepsSelectedEntitiesRule (the model keeps the selected entities, #miSelectedEntities).

Invariants: I am abstract (class-side #isAbstract), so Renraku does not run me; abstract models and models with subclasses are exempt; only models inside the MiAbstractModel hierarchy are checked (the others are reported by MiModelInheritanceRule).

Main API: subclasses implement #requiredSelector, and class-side #ruleName, #rationale, #uniqueIdentifierName; #basicCheck:, #isCheckedModel:, #isMissingIn:.
"
Class {
	#name : 'MiModelKeepsEntitiesRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'testing' }
MiModelKeepsEntitiesRule class >> isAbstract [

	^ self == MiModelKeepsEntitiesRule
]

{ #category : 'running' }
MiModelKeepsEntitiesRule >> basicCheck: aClass [

	^ (self isCheckedModel: aClass) and: [ self isMissingIn: aClass ]
]

{ #category : 'testing' }
MiModelKeepsEntitiesRule >> isCheckedModel: aClass [
	"A concrete model of the MiAbstractModel hierarchy (abstract models and models with subclasses are exempt)"

	^ (self isModel: aClass) and: [
		  aClass isAbstract not and: [
			  aClass subclasses isEmpty and: [
				  aClass inheritsFrom: MiAbstractModel ] ] ]
]

{ #category : 'testing' }
MiModelKeepsEntitiesRule >> isMissingIn: aClass [
	"aClass still inherits the required selector as subclassResponsibility from MiAbstractModel"

	^ (aClass lookupSelector: self requiredSelector) methodClass == MiAbstractModel
]

{ #category : 'accessing' }
MiModelKeepsEntitiesRule >> requiredSelector [
	"The selector, declared as subclassResponsibility in MiAbstractModel, that concrete models must implement"

	^ self subclassResponsibility
]
