"
I am the model of MiQueriesBrowser.

Purpose: keep the root query (working on the received entities), the selected query, and the entities selected in its result.

Collaborators:
- browser: MiQueriesBrowser;
- the queries (FQ queries): a tree whose root takes the received entities as input (#resetRootQueryForEntities:).

Invariants:
- the root query is named after the Moose model of the received entities (""No entities"" if there are none);
- the selected entities are always a collection, empty when nothing is selected in the result tree;
- #miSelectedEntities answers the selected entities (#selectedEntities:), empty if none; #entitiesForActions answers them or, if none, the result of the selected query.

Main API:
- #resetRootQueryForEntities:, #rootQuery, #selectedQuery, #selectedQuery:, #selectedQueryResult;
- #removeQuery:, #removeChild:fromParent:, #clearQueries, #queriesOfType:;
- #entities, #entities:, #selectedEntities:, #resetEntities, #miSelectedEntities, #entitiesForActions.
"
Class {
	#name : 'MiQueriesModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'rootQuery',
		'selectedQuery'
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

{ #category : 'accessing' }
MiQueriesModel >> entitiesForActions [
	"The actions work on the entities selected in the result tree or, when none is selected, on the whole result of the selected query (not on #entities, the input of the root query)"

	^ self miSelectedEntities ifEmpty: [ self selectedQueryResult ]
]

{ #category : 'initialization' }
MiQueriesModel >> initialize [

	super initialize.
	rootQuery := FQRootQuery new.
	selectedQuery := rootQuery
]

{ #category : 'accessing' }
MiQueriesModel >> miSelectedEntities [
	"The entities selected in the result tree (empty when none is selected)"

	^ selectedEntities
]

{ #category : 'brokerage' }
MiQueriesModel >> queriesOfClass: aFamixQueryClass [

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

	selectedEntities := #(  )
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
