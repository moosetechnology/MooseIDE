"
I check that all tools must be able to receive a collection of entities from the buses. The #canFollowEntities: method of a browser (or of the model it delegates to) must accept a collection; tools expecting a single entity use #anyOne on it.

Collaborators: MiAbstractArchitecturalRule (definitions of browsers and models, #isTool:); Renraku, which gives me each method (class-side #checksMethod).

Invariants:
- I am a static approximation, looking only at the messages sent to the argument of #canFollowEntities:. I report it when the argument receives a test that a collection does not satisfy (#singleEntitySelectors, e.g. #usesFamixTrait:, #isMooseEntity), or no message that a collection understands as such (#collectionAwareSelectors, e.g. #isCollection, #isMooseObject);
- not reported: methods answering only literal booleans (a tool that accepts everything or nothing), methods passing the argument to another #canFollowEntities:, and subclassResponsibility;
- I do not check #followEntities: itself; a run-time test will be needed for an exact check.

Main API: #basicCheck:, #shouldCheckMethod:, #selectorsSentTo:in:.
"
Class {
	#name : 'MiToolReceivesCollectionRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'testing - interest' }
MiToolReceivesCollectionRule class >> checksClass [
	^ false
]

{ #category : 'testing - interest' }
MiToolReceivesCollectionRule class >> checksMethod [
	^ true
]

{ #category : 'accessing' }
MiToolReceivesCollectionRule class >> rationale [
	^ 'Tools always receive a collection of entities from the buses. #canFollowEntities: must accept a collection; tools expecting one entity use #anyOne on it. This is a static approximation: a #canFollowEntities: that tests its argument as a single entity is reported.'
]

{ #category : 'accessing' }
MiToolReceivesCollectionRule class >> ruleName [
	^ 'MooseIDE tool may not accept a collection of entities'
]

{ #category : 'manifest' }
MiToolReceivesCollectionRule class >> uniqueIdentifierName [
	^ 'MiToolReceivesCollectionRule'
]

{ #category : 'private' }
MiToolReceivesCollectionRule >> answersOnlyLiteralBooleans: aMethod [

	| returns |
	returns := aMethod ast allChildren select: [ :node | node isReturn ].
	^ returns isNotEmpty and: [
		  returns allSatisfy: [ :return |
			  return value isLiteralNode and: [
				  #( true false ) includes: return value value ] ] ]
]

{ #category : 'running' }
MiToolReceivesCollectionRule >> basicCheck: aMethod [

	| argName sent |
	(self shouldCheckMethod: aMethod) ifFalse: [ ^ false ].
	aMethod isSubclassResponsibility ifTrue: [ ^ false ].
	(self answersOnlyLiteralBooleans: aMethod) ifTrue: [ ^ false ].
	argName := aMethod ast arguments first name.
	(self delegates: aMethod argument: argName) ifTrue: [ ^ false ].
	sent := self selectorsSentTo: argName in: aMethod.
	(sent anySatisfy: [ :selector | self singleEntitySelectors includes: selector ]) ifTrue: [ ^ true ].
	^ (sent anySatisfy: [ :selector | self collectionAwareSelectors includes: selector ]) not
]

{ #category : 'accessing' }
MiToolReceivesCollectionRule >> collectionAwareSelectors [
	"Messages that a collection of entities understands as such"

	^ #( #isCollection #isMooseObject #isEmpty #isNotEmpty #notEmpty #ifEmpty: #ifNotEmpty: #size #anyOne #do: #allSatisfy: #anySatisfy: #noneSatisfy: #select: #reject: #collect: #detect:ifNone: #asMooseGroup #asMooseSpecializedGroup #isMooseModel #mooseModel )
]

{ #category : 'private' }
MiToolReceivesCollectionRule >> delegates: aMethod argument: argName [
	"The argument is passed to a message checking it (#delegatingSelectors)"

	^ aMethod ast allChildren anySatisfy: [ :node |
		  node isMessage and: [
			  (self delegatingSelectors includes: node selector) and: [
				  node arguments first isVariable and: [ node arguments first name = argName ] ] ] ]
]

{ #category : 'accessing' }
MiToolReceivesCollectionRule >> delegatingSelectors [
	"Messages taking the received collection as argument and checking it: another #canFollowEntities:, or the test of MiAbstractBrowser that it holds Moose objects"

	^ #( #canFollowEntities: #isCollectionOfMooseObjects: )
]

{ #category : 'private' }
MiToolReceivesCollectionRule >> selectorsSentTo: argName in: aMethod [

	^ aMethod ast allChildren
		  select: [ :node |
			  node isMessage and: [
				  node receiver isVariable and: [ node receiver name = argName ] ] ]
		  thenCollect: [ :node | node selector ]
]

{ #category : 'testing' }
MiToolReceivesCollectionRule >> shouldCheckMethod: aMethod [

	^ aMethod selector = #canFollowEntities: and: [
		  self isTool: aMethod methodClass ]
]

{ #category : 'accessing' }
MiToolReceivesCollectionRule >> singleEntitySelectors [
	"Tests that a collection of entities does not satisfy"

	^ #( #usesFamixTrait: #isMooseEntity #isClass #isMethod #isType #isFunction #hasSourceAnchor #isStub )
]
