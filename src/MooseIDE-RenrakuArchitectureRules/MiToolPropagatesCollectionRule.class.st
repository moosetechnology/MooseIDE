"
I check that all tools must propagate a collection of entities on the buses. The #miSelectedEntities and #miSelectedItemToPropagate methods of browsers and models must answer a collection; tools expecting a single entity use #anyOne on it.

Collaborators: MiAbstractArchitecturalRule (definitions of browsers and models, #isTool:, #modelNameFor:); Renraku, which gives me each method (class-side #checksMethod).

Invariants:
- I am a static approximation: an answered expression is accepted only if it is recognizably a collection:
  - a literal array or {...};
  - a message known to answer a collection (#collectionSelectors, including delegation to #miSelectedEntities, #entities and #mooseModel: a Moose model is itself a collection of entities);
  - the creation of an instance of one of #collectionClasses;
  - ifEmpty:/ifNil:ifNotNil: whose possible values all qualify;
  - a message to self, or to specModel in a browser, whose method answers a collection (followed recursively; #visited stops cycles);
  - a temporary or instance variable whose assigned values all qualify, or an argument whose name says it is a collection (#collectionArgumentNameParts);
  - an exception signal (nothing is propagated).
  Anything else (nil, self, unknown accessors, other arguments) is reported. A run-time test will be needed for an exact check;
- methods that are only subclassResponsibility are not reported.

Main API: #basicCheck:, #shouldCheckMethod:, #answersCollection:, #isCollectionNode:in:.
"
Class {
	#name : 'MiToolPropagatesCollectionRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#instVars : [
		'visited'
	],
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'testing - interest' }
MiToolPropagatesCollectionRule class >> checksClass [
	^ false
]

{ #category : 'testing - interest' }
MiToolPropagatesCollectionRule class >> checksMethod [
	^ true
]

{ #category : 'accessing' }
MiToolPropagatesCollectionRule class >> rationale [
	^ 'Tools always propagate a collection of entities on the buses. #miSelectedEntities and #miSelectedItemToPropagate must answer a collection (tools expecting one entity use #anyOne on it). This is a static approximation: a return value that is not recognizably a collection is reported.'
]

{ #category : 'accessing' }
MiToolPropagatesCollectionRule class >> ruleName [
	^ 'MooseIDE tool may propagate something else than a collection'
]

{ #category : 'manifest' }
MiToolPropagatesCollectionRule class >> uniqueIdentifierName [
	^ 'MiToolPropagatesCollectionRule'
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> answersCollection: aMethod [
	"Whether all the expressions aMethod can answer are recognizably collections. A method already being looked at counts as one (recursion)"

	(visited includes: aMethod) ifTrue: [ ^ true ].
	visited add: aMethod.
	^ (self returnedNodesOf: aMethod) allSatisfy: [ :node |
		  self isCollectionNode: node in: aMethod ]
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> assignmentsTo: aName in: methods [

	^ methods flatCollect: [ :method |
		  method ast allChildren select: [ :node |
			  node isAssignment and: [ node variable name = aName ] ] ]
]

{ #category : 'running' }
MiToolPropagatesCollectionRule >> basicCheck: aMethod [

	(self shouldCheckMethod: aMethod) ifFalse: [ ^ false ].
	aMethod isSubclassResponsibility ifTrue: [ ^ false ].
	visited := Set new.
	^ (self answersCollection: aMethod) not
]

{ #category : 'accessing' }
MiToolPropagatesCollectionRule >> checkedSelectors [
	^ #( #miSelectedEntities #miSelectedItemToPropagate )
]

{ #category : 'accessing' }
MiToolPropagatesCollectionRule >> collectionArgumentNameParts [
	"Parts of an argument name telling that it is a collection (a Moose model is itself a collection of entities)"

	^ #( 'ollection' 'Group' 'Entities' 'List' 'Array' 'Set' 'MooseModel' )
]

{ #category : 'accessing' }
MiToolPropagatesCollectionRule >> collectionClasses [
	"Classes whose instances are collections of entities. A Moose model is itself a collection of entities"

	^ { Collection. MooseAbstractGroup }
]

{ #category : 'accessing' }
MiToolPropagatesCollectionRule >> collectionSelectors [
	"Messages known to answer a collection (a Moose model is itself a collection of entities). #result is the result of a FAMIX query; #propagatableEntitiesIn: is the MiAbstractBrowser helper for browsers showing any object; #mooseModelOf: answers the Moose model of received entities"

	^ #( #collect: #select: #reject: #flatCollect: #collect:thenSelect: #select:thenCollect: #collect:thenReject: #reject:thenCollect: #copyWith: #copyWithout: #sorted #sorted: #specialize #intersection: #union: #difference: #asMooseGroup #asMooseSpecializedGroup #asArray #asOrderedCollection #asSet #asCollection
	#items #selectedItems #entitiesTaggedWith:
	#mooseModel #mooseModelOf: #result #propagatableEntitiesIn:
	#miSelectedEntities #miSelectedItemToPropagate #entities )
		  copyWith: #,
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> isCollectionConditional: aNode in: aMethod [
	"x ifEmpty: [ ... ] and x ifNil: [ ... ] answer x or the block value; ifNil:ifNotNil: answers one of the block values"

	| branchesAreCollections |
	branchesAreCollections := aNode arguments allSatisfy: [ :arg |
		                          self isCollectionNode: arg in: aMethod ].
	(#( #ifNil:ifNotNil: #ifNotNil:ifNil: ) includes: aNode selector) ifTrue: [
		^ branchesAreCollections ].
	^ branchesAreCollections and: [
		  self isCollectionNode: aNode receiver in: aMethod ]
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> isCollectionCreation: aNode [

	^ (#( #new #new: #with: #with:with: #withAll: ) includes: aNode selector) and: [
		  aNode receiver isVariable and: [
			  (self class environment at: aNode receiver name asSymbol ifAbsent: [ nil ])
				  ifNil: [ false ]
				  ifNotNil: [ :global |
					  global isClass and: [
						  self collectionClasses anySatisfy: [ :class | global includesBehavior: class ] ] ] ] ]
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> isCollectionMessage: aNode in: aMethod [

	(self collectionSelectors includes: aNode selector) ifTrue: [ ^ true ].
	(self isCollectionCreation: aNode) ifTrue: [ ^ true ].
	(self isConditional: aNode) ifTrue: [ ^ self isCollectionConditional: aNode in: aMethod ].
	"a message to self or to the model of the browser: look at the method it runs"
	^ (self methodSentBy: aNode in: aMethod)
		  ifNil: [ false ]
		  ifNotNil: [ :method | self answersCollection: method ]
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> isCollectionNode: aNode in: aMethod [
	"Whether aNode is recognizably a collection. Unknown expressions are not"

	aNode isLiteralNode ifTrue: [
		^ aNode value isCollection and: [ aNode value isString not ] ].
	aNode isDynamicArray ifTrue: [ ^ true ].
	aNode isBlock ifTrue: [
		^ aNode body statements isNotEmpty and: [
			  self isCollectionNode: aNode body statements last in: aMethod ] ].
	aNode isMessage ifTrue: [ ^ self isCollectionMessage: aNode in: aMethod ].
	aNode isVariable ifTrue: [ ^ self isCollectionVariable: aNode in: aMethod ].
	aNode isCascade ifTrue: [ ^ self isCollectionNode: aNode messages last in: aMethod ].
	^ false
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> isCollectionVariable: aNode in: aMethod [
	"A temporary or an instance variable is a collection if all the values assigned to it are. An argument is if its name says so (#collectionArgumentNameParts, case ignored: entities, aGroup)"

	| assignments |
	aNode isArgumentVariable ifTrue: [
		^ self collectionArgumentNameParts anySatisfy: [ :part |
			  aNode name includesSubstring: part caseSensitive: false ] ].
	(aNode isTempVariable or: [ aNode isInstanceVariable ]) ifFalse: [ ^ false ].
	assignments := aNode isTempVariable
		ifTrue: [ self assignmentsTo: aNode name in: { aMethod } ]
		ifFalse: [ self assignmentsTo: aNode name in: (self methodsAssigningIn: aMethod methodClass) ].
	^ assignments isNotEmpty and: [
		  assignments allSatisfy: [ :assignment |
			  self isCollectionNode: assignment value in: assignment methodNode compiledMethod ] ]
]

{ #category : 'testing' }
MiToolPropagatesCollectionRule >> isConditional: aNode [

	^ #( #ifEmpty: #ifNotEmpty: #ifEmpty:ifNotEmpty: #ifNotEmpty:ifEmpty: #ifNil: #ifNil:ifNotNil: #ifNotNil:ifNil: ) includes: aNode selector
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> methodSentBy: aNode in: aMethod [
	"The method run by aNode when it is a message to self, or to specModel in a browser (its model is found by name). Nil when unknown"

	^ (self receiverClassOf: aNode in: aMethod) ifNotNil: [ :receiverClass |
		  receiverClass lookupSelector: aNode selector ]
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> methodsAssigningIn: aClass [
	"The methods of aClass and its MooseIDE superclasses, which can assign its instance variables"

	^ (aClass withAllSuperclasses select: [ :class | self isMooseIDEClass: class ])
		  flatCollect: [ :class | class methods ]
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> receiverClassOf: aNode in: aMethod [
	"The class of the receiver of aNode, when it is self or the specModel of a browser. Nil otherwise"

	aNode receiver isVariable ifFalse: [ ^ nil ].
	aNode receiver isSelfVariable ifTrue: [ ^ aMethod methodClass ].
	(aNode receiver name = #specModel and: [ self isBrowser: aMethod methodClass ]) ifFalse: [ ^ nil ].
	^ self class environment
		  at: (self modelNameFor: aMethod methodClass)
		  ifAbsent: [ nil ]
]

{ #category : 'private' }
MiToolPropagatesCollectionRule >> returnedNodesOf: aMethod [
	"The expressions aMethod can answer; self when the method has no return"

	| returns |
	returns := aMethod ast allChildren select: [ :node | node isReturn ].
	returns ifEmpty: [ ^ { OCVariableNode selfNode } ].
	^ returns collect: [ :return | return value ]
]

{ #category : 'testing' }
MiToolPropagatesCollectionRule >> shouldCheckMethod: aMethod [

	^ (self checkedSelectors includes: aMethod selector) and: [
		  self isTool: aMethod methodClass ]
]
