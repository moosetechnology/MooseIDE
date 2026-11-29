"
I check architectural rule 5: every concrete MooseIDE model keeps the entities displayed by its browser, i.e. it implements #entities (declared as subclassResponsibility in MiAbstractModel).

Collaborators: MiAbstractModel; my superclass MiModelKeepsEntitiesRule does the check.
Invariants: same exemptions as my superclass.
Main API: #requiredSelector answers #entities; #basicCheck: (inherited).
"
Class {
	#name : 'MiModelKeepsDisplayedEntitiesRule',
	#superclass : 'MiModelKeepsEntitiesRule',
	#category : 'MooseIDE-ArchitecturalRules',
	#package : 'MooseIDE-ArchitecturalRules'
}

{ #category : 'accessing' }
MiModelKeepsDisplayedEntitiesRule class >> rationale [
	^ 'A concrete MooseIDE model must answer the entities displayed by its browser (#entities), which MiAbstractModel declares as subclassResponsibility.'
]

{ #category : 'accessing' }
MiModelKeepsDisplayedEntitiesRule class >> ruleName [
	^ 'MooseIDE model does not keep its displayed entities'
]

{ #category : 'manifest' }
MiModelKeepsDisplayedEntitiesRule class >> uniqueIdentifierName [
	^ 'MiModelKeepsDisplayedEntitiesRule'
]

{ #category : 'accessing' }
MiModelKeepsDisplayedEntitiesRule >> requiredSelector [
	^ #entities
]
