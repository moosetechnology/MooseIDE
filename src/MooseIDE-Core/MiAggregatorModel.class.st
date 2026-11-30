"
I am the model of MiAggregatorBrowser.

Purpose: accumulate the entities received by the browser, and keep the ones selected in its list.

Collaborators:
- browser: MiAggregatorBrowser, which I ask to refresh its list (#updateEntityList:) when new entities arrive.

Invariants:
- #entities holds each aggregated entity once, in the order received (an OrderedCollection);
- #miSelectedItem answers the selected entities (synonym of #selectedEntities).

Main API:
- #entities: adds the received entities to the aggregated ones (not a plain setter);
- #entities, #selectedEntities, #selectedEntities:, #miSelectedItem;
- #removeSelectedEntities, #clearEntities;
- #numberOfEntities, #numberOfSelectedEntities.
"
Class {
	#name : 'MiAggregatorModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'selectedEntities'
	],
	#category : 'MooseIDE-Core-Logger',
	#package : 'MooseIDE-Core',
	#tag : 'Logger'
}

{ #category : 'api' }
MiAggregatorModel >> clearEntities [

	entities removeAll.
	selectedEntities removeAll.

	browser updateEntityList: self entities
]

{ #category : 'accessing' }
MiAggregatorModel >> entities: aCollection [
	"Received entities are added to the ones already aggregated, each one once (not a plain setter)"

	| known |
	known := entities asSet.
	aCollection do: [ :entity |
			(known includes: entity) ifFalse: [
					known add: entity.
					entities add: entity ] ].
	browser updateEntityList: self entities
]

{ #category : 'initialization' }
MiAggregatorModel >> initialize [

	super initialize.

	entities := OrderedCollection new.
	selectedEntities := OrderedCollection new
]

{ #category : 'accessing' }
MiAggregatorModel >> miSelectedItem [
	"overriden, synonym of #selectedEntities"

	^self selectedEntities
]

{ #category : 'api' }
MiAggregatorModel >> numberOfEntities [

	^entities size
]

{ #category : 'api' }
MiAggregatorModel >> numberOfSelectedEntities [

	^selectedEntities size
]

{ #category : 'api' }
MiAggregatorModel >> removeSelectedEntities [

	entities removeAll: selectedEntities.
	selectedEntities removeAll.

	browser updateEntityList: self entities
]

{ #category : 'accessing' }
MiAggregatorModel >> selectedEntities [

	^selectedEntities
]

{ #category : 'accessing' }
MiAggregatorModel >> selectedEntities: aCollection [

	selectedEntities := aCollection asOrderedCollection.

	browser updateStatusBar
]
