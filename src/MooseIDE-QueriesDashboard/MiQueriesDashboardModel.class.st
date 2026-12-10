"
I am the model of MiQueriesDashboardBrowser.

Purpose: keep the Moose model whose queries are shown in the dashboard.

Collaborators:
- the browser MiQueriesDashboardBrowser, which sets the Moose model and computes the queries.

Invariants:
- my browser slot is not set (the browser does not call #browser:);
- the queries slot is not used;
- #entities answers the received entities, from which #mooseModel is taken;
- #miSelectedEntities answers an empty collection: nothing is selected, so the actions work on all the received entities (#entitiesForActions).

Main API: #mooseModel, #mooseModel:, #entities.
"
Class {
	#name : 'MiQueriesDashboardModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'queries',
		'mooseModel'
	],
	#category : 'MooseIDE-QueriesDashboard-Browser',
	#package : 'MooseIDE-QueriesDashboard',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiQueriesDashboardModel >> entities: aCollection [

	super entities: aCollection.
	mooseModel := self mooseModelOf: aCollection
]

{ #category : 'accessing' }
MiQueriesDashboardModel >> miSelectedEntities [
	"The queries dashboard propagates nothing"

	^ #(  )
]

{ #category : 'accessing' }
MiQueriesDashboardModel >> mooseModel [

	^ mooseModel
]

{ #category : 'accessing' }
MiQueriesDashboardModel >> mooseModel: anObject [

	mooseModel := anObject
]
