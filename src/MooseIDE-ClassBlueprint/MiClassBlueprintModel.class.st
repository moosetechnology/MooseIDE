"
I am the model of MiClassBlueprintBrowser.

Purpose: keep the type (class) displayed by the blueprint.

Collaborators:
- browser: MiClassBlueprintBrowser, which sets the type with #currentType: when it receives one.

Invariants:
- #entities answers the current type in a collection (empty when there is none);
- #miSelectedItem answers the current type itself, not a collection.

Main API: #currentType, #currentType:, #entities, #miSelectedItem.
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
MiClassBlueprintModel >> entities [

	^ currentType ifNil: [ #(  ) ] ifNotNil: [ { currentType } ]
]

{ #category : 'accessing' }
MiClassBlueprintModel >> miSelectedItem [

	^ currentType
]
