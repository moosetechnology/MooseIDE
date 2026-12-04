"
I let the user choose the query a visualization uses to get the children, the clients or the providers of an entity, in a drop list of the queries available in the application, the default query of the application first.

Collaborators:
- the application, which answers #availableQueries and the default queries (#defaultChildrenQuery, #defaultClientsQuery, #defaultProvidersQuery);
- the configuration, which answers and stores the chosen query (#childrenQuery, #clientsQuery or #providersQuery, and their setters).

Invariants:
- after creation, the caller sends one of #beForChildren, #beForClients or #beForProviders: it sets my label and help, selects the query of the configuration and says where the choice is stored. Without it, the choice is stored nowhere.

Main API:
- #beForChildren, #beForClients, #beForProviders.
"
Class {
	#name : 'MiQuerySettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'droplist'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'as yet unclassified' }
MiQuerySettingPresenter >> beForChildren [

	self
		label: 'Children query';
		help: 'Query used to get the children of an entity'.

	droplist
		items: (droplist items
				 addFirst: self application defaultChildrenQuery;
				 yourself);
		selectItem: configuration childrenQuery;
		whenSelectedItemChangedDo: [ :query | configuration childrenQuery: query ]
]

{ #category : 'as yet unclassified' }
MiQuerySettingPresenter >> beForClients [

	self
		label: 'Clients query';
		help: 'Query used to get the clients of an entity, i.e. dependencies to this entity'.

	droplist
		items: (droplist items
				 addFirst: self application defaultClientsQuery;
				 yourself);
		selectItem: configuration clientsQuery;
		whenSelectedItemChangedDo: [ :query | configuration clientsQuery: query ]
]

{ #category : 'as yet unclassified' }
MiQuerySettingPresenter >> beForProviders [

	self
		label: 'Providers query';
		help: 'Query used to get the providers of an entity, i.e. dependencies from this entity'.

	droplist
		items: (droplist items
				 addFirst: self application defaultProvidersQuery;
				 yourself);
		selectItem: configuration providersQuery;
		whenSelectedItemChangedDo: [ :query | configuration providersQuery: query ]
]

{ #category : 'layout' }
MiQuerySettingPresenter >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		  add: droplist;
		  yourself
]

{ #category : 'initialization' }
MiQuerySettingPresenter >> initializePresenters [

	droplist := self newDropList
		            items: self application availableQueries;
		            display: [ :query | query name ];
		            yourself
]
