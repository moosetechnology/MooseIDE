"
I am the model of MiInspectorBrowser.

Purpose: keep the object inspected by the browser.

Collaborators:
- browser: MiInspectorBrowser, which sets the entity it receives, and which knows the object inspected in its last page.

Invariants:
- #entities answers the received entities; #entity is the inspected object: the entity of a one-element collection, the collection otherwise (a Moose model as itself);
- #miSelectedItem asks the browser, as the selection is kept by the inspector itself.

Main API: #entity, #entity:, #entities, #miSelectedItem.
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
MiInspectorModel >> entity [

	^ entity
]

{ #category : 'accessing' }
MiInspectorModel >> entity: anObject [

	entity := anObject
]

{ #category : 'accessing' }
MiInspectorModel >> miSelectedItem [
	"the inspector keeps its own model"

	^ browser miSelectedItem
]
