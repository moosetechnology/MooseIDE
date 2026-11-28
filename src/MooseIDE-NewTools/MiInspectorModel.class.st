"
I am the model of MiInspectorBrowser.

Purpose: keep the object inspected by the browser.

Collaborators:
- browser: MiInspectorBrowser, which sets the entity it receives, and which knows the object inspected in its last page.

Invariants:
- #entities answers the inspected entity in a collection (empty when there is none);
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
MiInspectorModel >> entities [

	^entity
		ifNil: [ #() ]
		ifNotNil: [ { entity} ]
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
