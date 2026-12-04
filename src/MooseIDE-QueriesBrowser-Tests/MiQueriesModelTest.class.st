"
I test `MiQueriesModel`, the model of the Queries Browser: adding, selecting, removing and clearing queries in its query tree, and resetting the root query on new entities.

## Collaborators & Context
- `MiQueriesBrowser`: built in setUp on my model, it receives the classes and methods of `FQTestsHelper`.
- `MiAbstractApplicationTest`: each test runs with a `MiTestApplication` as `MiApplication current`.

## Assumptions & Invariants
- `specModel` holds the entities of `FQTestsHelper` when a test starts; its root query has no child.

## Main API
- The tests only; `#unionQuery` builds a union of two subqueries of the root query.
"
Class {
	#name : 'MiQueriesModelTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'specModel'
	],
	#category : 'MooseIDE-QueriesBrowser-Tests-Queries Browser',
	#package : 'MooseIDE-QueriesBrowser-Tests',
	#tag : 'Queries Browser'
}

{ #category : 'running' }
MiQueriesModelTest >> setUp [

	| browser |
	super setUp.
	specModel := MiQueriesModel new.
	browser := MiQueriesBrowser newApplication: application model: specModel.
	browser followEntities: FQTestsHelper new classesAndMethods
]

{ #category : 'tests' }
MiQueriesModelTest >> testAddNewNAryQuery [

	| unionQuery |
	unionQuery := self unionQuery.

	specModel rootQuery addChild: unionQuery.
	specModel selectedQuery: unionQuery.

	self assert: (specModel rootQuery children includes: unionQuery).
	self assert: specModel selectedQuery equals: unionQuery
]

{ #category : 'tests' }
MiQueriesModelTest >> testClearQueries [

	| query query2 |
	query := FQBooleanQuery new property: #isAbstract.
	query beChildOf: specModel rootQuery.
	query2 := FQBooleanQuery new property: #isStub.
	query2 beChildOf: query.

	specModel selectedQuery: query2.

	self assertCollection: specModel rootQuery allChildren hasSameElements: {
			query.
			query2 }.
	self assert: specModel selectedQuery equals: query2.
	specModel clearQueries.
	self assertEmpty: specModel rootQuery allChildren.
	self assert: specModel selectedQuery equals: specModel rootQuery
]

{ #category : 'tests' }
MiQueriesModelTest >> testRemoveNAryQuery [

	| unionQuery |
	unionQuery := self unionQuery.
	specModel rootQuery addChild: unionQuery.

	self assert: specModel rootQuery children anyOne equals: unionQuery subqueries first.

	specModel removeQuery: unionQuery.

	self deny: (specModel rootQuery children includes: unionQuery)
]

{ #category : 'tests' }
MiQueriesModelTest >> testRemoveQuery [

	| query query2 |
	query := FQBooleanQuery new property: #isAbstract.
	query beChildOf: specModel rootQuery.
	query2 := FQBooleanQuery new property: #isStub.
	query2 beChildOf: query.

	specModel removeQuery: query.

	self assertEmpty: specModel rootQuery allChildren
]

{ #category : 'tests' }
MiQueriesModelTest >> testResetRootQueryForEntities [

	| query1 initialResult newResult |
	query1 := FQStringQuery defaultForParent: specModel rootQuery.
	query1
		property: #name;
		comparator: #includesSubstring:;
		valueToCompare: 'a'.

	specModel selectedQuery: query1.

	initialResult := specModel rootQuery result.
	newResult := MooseGroup with:
		             (MooseEntity new mooseModel: (MooseModel new
				               name: 'testModel';
				               yourself)).

	specModel resetRootQueryForEntities: newResult.

	self assert: specModel rootQuery result equals: newResult.
	self assert: specModel selectedQuery equals: specModel rootQuery
]

{ #category : 'defaults' }
MiQueriesModelTest >> unionQuery [

	| subqueries union |
	subqueries := {
		              (FQBooleanQuery property: #isDead).
		              (FQTypeQuery new type: FamixStClass) }.
	union := FQUnionQuery new.
	subqueries do: [ :parent | parent beChildOf: specModel rootQuery ].

	union subqueries: subqueries.
	^ union
]
