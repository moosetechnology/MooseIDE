"
I check that the Inspect, Propagate and Tag actions work on the selected entities and, if there are none, on all the received entities. That fallback is done once, by MiAbstractModel>>#entitiesForActions; a model's #miSelectedEntities answers only the selection (possibly empty) and must not fall back to the received entities.

Collaborators: MiAbstractArchitecturalRule (#isModel:); Renraku, which gives me each class (class-side #checksClass); MiAbstractModel>>#entitiesForActions.

Invariants:
- I am a static approximation: a model is reported when the #miSelectedEntities it defines itself refers to the #entities instance variable or sends #entities. Fallbacks to other state (e.g. dead entities, the result of a query) are not detected: such models override #entitiesForActions;
- #miSelectedEntities methods of browsers are out of my scope (they delegate to the model).

Main API: #basicCheck:, #fallsBackToEntities:.
"
Class {
	#name : 'MiModelSelectionDoesNotFallBackRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'accessing' }
MiModelSelectionDoesNotFallBackRule class >> rationale [

	^ 'The Inspect, Propagate and Tag actions work on the selected entities and, if there are none, on all the received entities (#entitiesForActions of MiAbstractModel). #miSelectedEntities must answer only the selection, possibly empty: do not fall back to #entities in it, and override #entitiesForActions if the default is not #entities.'
]

{ #category : 'accessing' }
MiModelSelectionDoesNotFallBackRule class >> ruleName [

	^ 'MooseIDE model #miSelectedEntities falls back to #entities'
]

{ #category : 'manifest' }
MiModelSelectionDoesNotFallBackRule class >> uniqueIdentifierName [

	^ 'MiModelSelectionDoesNotFallBackRule'
]

{ #category : 'running' }
MiModelSelectionDoesNotFallBackRule >> basicCheck: aClass [
	"Only the #miSelectedEntities defined by the model itself is checked"

	^ (self isModel: aClass) and: [
		  (aClass includesSelector: #miSelectedEntities) and: [ self fallsBackToEntities: aClass >> #miSelectedEntities ] ]
]

{ #category : 'testing' }
MiModelSelectionDoesNotFallBackRule >> fallsBackToEntities: aMethod [
	"True if the method reads the model's own entities: the #entities instance variable, or #entities sent to self or super (the entities of another object, e.g. a log, do not count)"

	^ aMethod ast allChildren anySatisfy: [ :node |
		  (node isVariable and: [ node isInstanceVariable and: [ node name = #entities ] ]) or: [
			  node isMessage and: [
				  node selector = #entities and: [ node receiver isSelfVariable or: [ node receiver isSuperVariable ] ] ] ] ]
]
