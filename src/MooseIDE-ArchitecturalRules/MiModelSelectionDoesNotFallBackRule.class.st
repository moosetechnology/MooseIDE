"
I check architectural rule 10: the Inspect, Propagate and Tag actions work on the selected entities and, if there are none, on all the received entities. That fallback is done once, by MiAbstractModel>>#entitiesForActions; a model's #miSelectedItem answers only the selection (possibly empty) and must not fall back to the received entities.

Collaborators: MiAbstractArchitecturalRule (#isModel:); Renraku, which gives me each class (class-side #checksClass); MiAbstractModel>>#entitiesForActions.

Invariants:
- I am a static approximation: a model is reported when the #miSelectedItem it defines itself refers to the #entities instance variable or sends #entities. Fallbacks to other state (e.g. dead entities, the result of a query) are not detected: such models override #entitiesForActions;
- #miSelectedItem methods of browsers are out of my scope (they delegate to the model).

Main API: #basicCheck:, #fallsBackToEntities:.
"
Class {
	#name : 'MiModelSelectionDoesNotFallBackRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#category : 'MooseIDE-ArchitecturalRules',
	#package : 'MooseIDE-ArchitecturalRules'
}

{ #category : 'accessing' }
MiModelSelectionDoesNotFallBackRule class >> rationale [

	^ 'The Inspect, Propagate and Tag actions work on the selected entities and, if there are none, on all the received entities (#entitiesForActions of MiAbstractModel). #miSelectedItem must answer only the selection, possibly empty: do not fall back to #entities in it, and override #entitiesForActions if the default is not #entities.'
]

{ #category : 'accessing' }
MiModelSelectionDoesNotFallBackRule class >> ruleName [

	^ 'MooseIDE model #miSelectedItem falls back to #entities'
]

{ #category : 'manifest' }
MiModelSelectionDoesNotFallBackRule class >> uniqueIdentifierName [

	^ 'MiModelSelectionDoesNotFallBackRule'
]

{ #category : 'running' }
MiModelSelectionDoesNotFallBackRule >> basicCheck: aClass [
	"Only the #miSelectedItem defined by the model itself is checked"

	^ (self isModel: aClass) and: [
		  (aClass includesSelector: #miSelectedItem) and: [ self fallsBackToEntities: aClass >> #miSelectedItem ] ]
]

{ #category : 'testing' }
MiModelSelectionDoesNotFallBackRule >> fallsBackToEntities: aMethod [
	"True if the method reads the #entities instance variable or sends #entities"

	^ aMethod ast allChildren anySatisfy: [ :node |
		  (node isVariable and: [ node name = #entities ]) or: [ node isMessage and: [ node selector = #entities ] ] ]
]
