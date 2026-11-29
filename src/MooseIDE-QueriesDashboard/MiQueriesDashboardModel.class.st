"
I am the model of MiQueriesDashboardBrowser.

Purpose: keep the Moose model whose queries are shown in the dashboard.

Collaborators:
- the browser MiQueriesDashboardBrowser, which sets the Moose model and computes the queries.

Invariants:
- my browser slot is not set (the browser does not call #browser:);
- the queries slot is not used;
- #entities answers the Moose model (itself a collection of entities), nil until the browser receives an entity;
- #miSelectedItem is not implemented yet (it is still the subclassResponsibility of MiAbstractModel).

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
MiQueriesDashboardModel >> entities [
	"The Moose model of the dashboard, which is itself a collection of entities"

	^ mooseModel
]

{ #category : 'accessing' }
MiQueriesDashboardModel >> mooseModel [

	^ mooseModel
]

{ #category : 'accessing' }
MiQueriesDashboardModel >> mooseModel: anObject [

	mooseModel := anObject
]
