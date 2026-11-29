"
I check architectural rule 5: every concrete MooseIDE model keeps the entities displayed by its browser in the #entities instance variable inherited from MiAbstractModel. MiAbstractBrowser>>#followEntities: sets it with #entities:, and #entities answers it; I report the models that override the #entities getter, which may then answer something else.

Collaborators: MiAbstractModel; my superclass MiModelKeepsEntitiesRule (#isCheckedModel:).
Invariants: same exemptions as my superclass; models overriding #entities: (calling super) are not reported.
Main API: #requiredSelector answers #entities; #basicCheck:.
"
Class {
	#name : 'MiModelKeepsDisplayedEntitiesRule',
	#superclass : 'MiModelKeepsEntitiesRule',
	#category : 'MooseIDE-ArchitecturalRules',
	#package : 'MooseIDE-ArchitecturalRules'
}

{ #category : 'accessing' }
MiModelKeepsDisplayedEntitiesRule class >> rationale [
	^ 'Rule 5: the model keeps the entities displayed by its browser in the #entities instance variable of MiAbstractModel, set by MiAbstractBrowser>>#followEntities: through #entities:. A model overriding the #entities getter may answer something else than what it received; override #entities: instead, calling super.'
]

{ #category : 'accessing' }
MiModelKeepsDisplayedEntitiesRule class >> ruleName [
	^ 'MooseIDE model overrides the inherited #entities'
]

{ #category : 'manifest' }
MiModelKeepsDisplayedEntitiesRule class >> uniqueIdentifierName [
	^ 'MiModelKeepsDisplayedEntitiesRule'
]

{ #category : 'running' }
MiModelKeepsDisplayedEntitiesRule >> basicCheck: aClass [
	"The inherited #entities answers the entities received by the browser; a model overriding it may answer something else"

	^ (self isCheckedModel: aClass) and: [
		  (aClass lookupSelector: self requiredSelector) methodClass ~~ MiAbstractModel ]
]

{ #category : 'accessing' }
MiModelKeepsDisplayedEntitiesRule >> requiredSelector [
	^ #entities
]
