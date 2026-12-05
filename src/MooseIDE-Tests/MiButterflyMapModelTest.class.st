"
I test `MiButterflyMapModel`, the model of the Butterfly Map: its default queries (children, clients, providers), the children it finds for an entity, and that setting the current entity asks the browser to redraw.

## Collaborators & Context
- The browser is a `Mock` whose `#application` answers the test application.
- `MiAbstractApplicationTest`: each test runs with a `MiTestApplication` as `MiApplication current`.

## Assumptions & Invariants
- `model` has a current entity (a `Mock`) when a test starts.

## Main API
- The tests only.
"
Class {
	#name : 'MiButterflyMapModelTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'model'
	],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiButterflyMapModelTest >> setUp [

	| browser |
	super setUp.

	browser := Mock new.
	browser stub application willReturn: self application.

	model := MiButterflyMapModel new
		         browser: browser;
		         yourself.

	model currentEntity: Mock new
]

{ #category : 'running' }
MiButterflyMapModelTest >> testChildrenFor [

	| children |
	children := model childrenFor: MooseEntity new.
	self assert: children isMooseObject
]

{ #category : 'running' }
MiButterflyMapModelTest >> testDefaultChildrenQueryIsNotNil [

	self deny: model defaultChildrenQuery equals: nil.
	self assert: model defaultChildrenQuery isValid
]

{ #category : 'running' }
MiButterflyMapModelTest >> testDefaultClientsQuery [

	self deny: (model instVarNamed: #clientsQuery) equals: nil
]

{ #category : 'running' }
MiButterflyMapModelTest >> testDefaultProvidersQuery [

	self deny: (model instVarNamed: #providersQuery) equals: nil
]

{ #category : 'running' }
MiButterflyMapModelTest >> testSetCurrentEntityShouldNotifyBrowser [

	model currentEntity: Mock new.
	model browser should receive runVisualization
]
