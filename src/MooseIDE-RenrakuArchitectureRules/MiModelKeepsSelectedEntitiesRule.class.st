"
I check that every concrete MooseIDE model keeps the entities selected in its browser, i.e. it implements #miSelectedEntities (declared as subclassResponsibility in MiAbstractModel).

Collaborators: MiAbstractModel; my superclass MiModelKeepsEntitiesRule does the check.
Invariants: same exemptions as my superclass.
Main API: #requiredSelector answers #miSelectedEntities; #basicCheck: (inherited).
"
Class {
	#name : 'MiModelKeepsSelectedEntitiesRule',
	#superclass : 'MiModelKeepsEntitiesRule',
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'accessing' }
MiModelKeepsSelectedEntitiesRule class >> rationale [
	^ 'A concrete MooseIDE model must answer the entities selected in its browser (#miSelectedEntities), which MiAbstractModel declares as subclassResponsibility. The browser propagates them.'
]

{ #category : 'accessing' }
MiModelKeepsSelectedEntitiesRule class >> ruleName [
	^ 'MooseIDE model does not keep its selected entities'
]

{ #category : 'manifest' }
MiModelKeepsSelectedEntitiesRule class >> uniqueIdentifierName [
	^ 'MiModelKeepsSelectedEntitiesRule'
]

{ #category : 'accessing' }
MiModelKeepsSelectedEntitiesRule >> requiredSelector [
	^ #miSelectedEntities
]
