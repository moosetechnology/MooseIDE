"
I am the model of MiClassBlueprintBrowser.

Purpose: keep the type (class) displayed by the blueprint.

Collaborators:
- browser: MiClassBlueprintBrowser, which sets the type with #currentType: when it receives one.

Invariants:
- #entities answers the received entities; #currentType is one of them;
- #miSelectedEntities answers the current type itself, not a collection.

Main API: #currentType, #currentType:, #entities, #miSelectedEntities.
"
Class {
	#name : 'MiClassBlueprintModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'currentType'
	],
	#category : 'MooseIDE-ClassBlueprint',
	#package : 'MooseIDE-ClassBlueprint'
}

{ #category : 'accessing' }
MiClassBlueprintModel >> currentType [

	^ currentType
]

{ #category : 'accessing' }
MiClassBlueprintModel >> currentType: aFamixClass [

	currentType := aFamixClass
]

{ #category : 'accessing' }
MiClassBlueprintModel >> entities: aCollection [
	"The blueprint shows one of the received types"

	super entities: aCollection.
	self currentType: aCollection anyOne
]

{ #category : 'accessing' }
MiClassBlueprintModel >> miSelectedEntities [

	^ currentType ifNil: [ #(  ) ] ifNotNil: [ :type | { type } ]
]
