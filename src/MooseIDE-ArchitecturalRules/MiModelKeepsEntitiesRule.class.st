"
I am the abstract superclass of the rules checking that every concrete MooseIDE model implements a selector that MiAbstractModel declares as subclassResponsibility.

Collaborators: MiAbstractModel; definitions inherited from MiAbstractArchitecturalRule; my subclasses MiModelKeepsDisplayedEntitiesRule (rule 5, #entities) and MiModelKeepsSelectedEntitiesRule (rule 6, #miSelectedItem).

Invariants: I am abstract (class-side #isAbstract), so Renraku does not run me; abstract models and models with subclasses are exempt; only models inside the MiAbstractModel hierarchy are checked (the others are reported by MiModelInheritanceRule).

Main API: subclasses implement #requiredSelector, and class-side #ruleName, #rationale, #uniqueIdentifierName; #basicCheck:, #isMissingIn:.
"
Class {
	#name : 'MiModelKeepsEntitiesRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#category : 'MooseIDE-ArchitecturalRules',
	#package : 'MooseIDE-ArchitecturalRules'
}

{ #category : 'testing' }
MiModelKeepsEntitiesRule class >> isAbstract [

	^ self == MiModelKeepsEntitiesRule
]

{ #category : 'running' }
MiModelKeepsEntitiesRule >> basicCheck: aClass [

	^ (self isModel: aClass) and: [
		  aClass isAbstract not and: [
			  aClass subclasses isEmpty and: [
				  (aClass inheritsFrom: MiAbstractModel) and: [
					  self isMissingIn: aClass ] ] ] ]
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
