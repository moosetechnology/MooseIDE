"
I am the model of MiQueriesBrowser.

Purpose: keep the root query (working on the received entities), the selected query, and the entities selected in its result.

Collaborators:
- browser: MiQueriesBrowser;
- the queries (FQ queries): a tree whose root takes the received entities as input (#resetRootQueryForEntities:).

Invariants:
- the root query is named after the Moose model of the received entities (""No entities"" if there are none);
- #miSelectedItem answers the selected entities (#selectEntities:) or, if none, the result of the selected query.

Main API:
- #resetRootQueryForEntities:, #rootQuery, #selectedQuery, #selectedQuery:, #selectedQueryResult;
- #removeQuery:, #removeChild:fromParent:, #clearQueries, #queriesOfType:;
- #entities, #entities:, #selectEntities:, #resetEntities, #miSelectedItem.
"
Class {
	#name : 'MiQueriesModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'rootQuery',
		'selectedQuery',
		'selectedEntities'
	],
	#category : 'MooseIDE-QueriesBrowser-Model',
	#package : 'MooseIDE-QueriesBrowser',
	#tag : 'Model'
}

{ #category : 'actions' }
MiQueriesModel >> clearQueries [

	self rootQuery children removeAll.
	self selectedQuery: self rootQuery
]

{ #category : 'accessing' }
MiQueriesModel >> entities: aCollection [
	"Only the queryable entities are kept; they are the input of the root query"

	| queryable |
	queryable := aCollection asMooseGroup select: #isQueryable.
	super entities: queryable.
	self resetRootQueryForEntities: queryable
]

{ #category : 'initialization' }
MiQueriesModel >> initialize [

	super initialize.
	rootQuery := FQRootQuery new.
	selectedQuery := rootQuery
]

{ #category : 'accessing' }
MiQueriesModel >> miSelectedItem [

	selectedEntities ifNotNil: [ ^ selectedEntities ].
	^ self selectedQueryResult
]

{ #category : 'brokerage' }
MiQueriesModel >> queriesOfType: aFamixQueryClass [

	^ self rootQuery allChildren select: [ :query |
		  query isKindOf: aFamixQueryClass ]
]

{ #category : 'removing' }
MiQueriesModel >> removeChild: childToRemove fromParent: aParent [

	(aParent children includes: childToRemove) ifTrue: [ 
		aParent removeChild: childToRemove.
		^ self ].
	aParent children do: [ :aChild | 
		self removeChild: childToRemove fromParent: aChild ]
]

{ #category : 'removing' }
MiQueriesModel >> removeQuery: aQuery [

	self removeChild: aQuery fromParent: self rootQuery
]

{ #category : 'initialization' }
MiQueriesModel >> resetEntities [

	selectedEntities := nil
]

{ #category : 'initialization' }
MiQueriesModel >> resetRootQueryForEntities: receivedEntities [

	self rootQuery
		resetResult;
		input: receivedEntities.
	self rootQuery name: (receivedEntities isEmptyOrNil
			 ifTrue: [ 'No entities' ]
			 ifFalse: [ receivedEntities first mooseModel name ]).
	self selectedQuery: self rootQuery
]

{ #category : 'accessing' }
MiQueriesModel >> rootQuery [

	^ rootQuery
]

{ #category : 'accessing' }
MiQueriesModel >> selectEntities: aMooseObject [

	aMooseObject isMooseEntity ifTrue: [ selectedEntities := aMooseObject ].
	aMooseObject isEmpty ifFalse: [ selectedEntities := aMooseObject ]
]

{ #category : 'accessing' }
MiQueriesModel >> selectedEntities [

	^ selectedEntities
]

{ #category : 'accessing' }
MiQueriesModel >> selectedEntities: aCollection [
	"The entities selected in the result tree of the browser"

	selectedEntities := aCollection
]

{ #category : 'accessing' }
MiQueriesModel >> selectedQuery [

	^ selectedQuery ifNil: [ selectedQuery := rootQuery ]
]

{ #category : 'accessing' }
MiQueriesModel >> selectedQuery: anObject [

	selectedQuery := anObject
]

{ #category : 'accessing' }
MiQueriesModel >> selectedQueryResult [

	^ selectedQuery result
]
