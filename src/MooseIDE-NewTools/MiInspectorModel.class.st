"
I am the model of MiInspectorBrowser.

Purpose: keep the object inspected by the browser.

Collaborators:
- browser: MiInspectorBrowser, which sets the entity it receives, and tells me the entities of its last page.

Invariants:
- #entities answers the received entities; #entity is the inspected object: the entity of a one-element collection, the collection otherwise (a Moose model as itself);
- #miSelectedEntities answers #selectedEntities, which the browser sets (#updateSelectionFromLastPage) to the entities of the object shown in the last page of the inspector; #entitiesForActions is the same (no fallback to the received entities).

Main API: #entity, #entity:, #entities, #miSelectedEntities.
"
Class {
	#name : 'MiInspectorModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'entity'
	],
	#category : 'MooseIDE-NewTools-Inspector',
	#package : 'MooseIDE-NewTools',
	#tag : 'Inspector'
}

{ #category : 'accessing' }
MiInspectorModel >> entities: aCollection [
	"Inspects the received entity when there is only one, the collection otherwise (a Moose model is inspected as itself)"

	super entities: aCollection.
	entity := ((aCollection isMooseObject and: [ aCollection isMooseModel ]) not and: [ aCollection size = 1 ])
		          ifTrue: [ aCollection anyOne ]
		          ifFalse: [ aCollection ]
]

{ #category : 'accessing' }
MiInspectorModel >> entitiesForActions [
	"The inspector acts only on the object of its last page: when it holds no Moose entity, there is nothing to act on, whatever the received entities"

	^ self miSelectedEntities
]

{ #category : 'accessing' }
MiInspectorModel >> entity [

	^ entity
]

{ #category : 'accessing' }
MiInspectorModel >> entity: anObject [

	entity := anObject
]

{ #category : 'accessing' }
MiInspectorModel >> miSelectedEntities [
	"The entities of the object shown in the last page of the inspector: the browser keeps #selectedEntities up to date (MiInspectorBrowser>>#updateSelectionFromLastPage)"

	^ selectedEntities
]
