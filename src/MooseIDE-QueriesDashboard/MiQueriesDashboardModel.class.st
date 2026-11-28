"
I am the model of MiQueriesDashboardBrowser.

Purpose: keep the Moose model whose queries are shown in the dashboard.

Collaborators:
- the browser MiQueriesDashboardBrowser, which sets the Moose model and computes the queries.

Invariants:
- my browser slot is not set (the browser does not call #browser:);
- the queries slot is not used;
- #entities and #miSelectedItem are not implemented yet (they are still the subclassResponsibility of MiAbstractModel).

Main API: #mooseModel, #mooseModel:.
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
MiQueriesDashboardModel >> mooseModel [

	^ mooseModel
]

{ #category : 'accessing' }
MiQueriesDashboardModel >> mooseModel: anObject [

	mooseModel := anObject
]
