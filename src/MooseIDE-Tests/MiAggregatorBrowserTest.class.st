Class {
	#name : 'MiAggregatorBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiAggregatorBrowserTest >> browserClass [

	^MiAggregatorBrowser
]

{ #category : 'running' }
MiAggregatorBrowserTest >> mooseObjects [
	"overriding because aggregatorBrowser cannot accept MooseObject-s"

	^{ self anEntity: 'a' . self anEntity: 'b' }
]

{ #category : 'tests' }
MiAggregatorBrowserTest >> testActivateActionButtons [

	| entities |
	browser actionButtons do: [ :button | self deny: button isEnabled ].

	entities := self mooseObjects.
	browser followEntities: entities.
	browser updateToolbar.

	browser actionButtons do: [ :button | self assert: button isEnabled ]
]

{ #category : 'tests - opening' }
MiAggregatorBrowserTest >> testCanOpenOnMooseEntity [

	| newBrowser |
	self application miPropagate: { self anEntity: 'a' }.
	self
		shouldnt: [
				newBrowser := self browserClass openForTests: self application.
				newBrowser window close ]
		raise: Error
]

{ #category : 'running' }
MiAggregatorBrowserTest >> testCanPropagateAfterFollow [
	"With nothing selected, the actions work on all the received entities"

	| entities |
	entities := self mooseObjects.
	browser followEntities: entities.
	self assert: browser canPropagate.

	browser specModel selectedEntities: { entities first }.
	self assert: browser canPropagate
]

{ #category : 'running' }
MiAggregatorBrowserTest >> testCannotPropagateWhenEmpty [

	self deny: browser canPropagate.

]

{ #category : 'running' }
MiAggregatorBrowserTest >> testClearEntities [

	browser followEntities: self mooseObjects.

	self denyEmpty: browser specModel entities.

	browser btnClear click.
	self assertEmpty: browser specModel entities
]

{ #category : 'tests - buses' }
MiAggregatorBrowserTest >> testFollowBusTriggersSelectEntity [

	| propagatedEntity |
	propagatedEntity := { self anEntity: 'a' }.

	browser stub.

	self application miPropagate: propagatedEntity.

	browser followBus: self bus.
	browser should receive receiveEntities: propagatedEntity
]

{ #category : 'running' }
MiAggregatorBrowserTest >> testFollowEntity [

	self assertEmpty: browser specModel entities.

	browser followEntities: self mooseObjects.

	self assert: browser specModel entities size equals: 2
]

{ #category : 'running' }
MiAggregatorBrowserTest >> testMiSelectedEntitiesWithSelection [

	| entities |
	entities := self mooseObjects.

	browser followEntities: entities.
	browser specModel selectedEntities: { entities first }.

	self assert: browser miSelectedEntities size equals: 1.
	self assert: browser miSelectedItemToPropagate size equals: 1
]

{ #category : 'running' }
MiAggregatorBrowserTest >> testMiSelectedEntitiesWithoutSelection [

	browser followEntities: self mooseObjects.

	self assert: browser miSelectedEntities isEmpty.
	self assert: browser miSelectedItemToPropagate size equals: 2
]

{ #category : 'running' }
MiAggregatorBrowserTest >> testRemoveEntities [

	| entities |
	entities := self mooseObjects.

	browser followEntities: entities.
	browser specModel selectedEntities: { entities first }.

	self assert: browser specModel entities size equals: 2.

	browser btnRemove click.

	self assert: browser specModel entities size equals: 1
]
