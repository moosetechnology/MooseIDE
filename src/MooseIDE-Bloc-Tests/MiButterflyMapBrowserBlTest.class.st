"
The tests of the butterfly map browser (`MiAbstractButterflyMapBrowserTest`), on its Bloc front-end (`MiButterflyMapBrowserBl`), plus the drawing of the followed entity, the selection, and Be central node.

## Collaborators & Context
- `MiAbstractButterflyMapBrowserTest`: the tests of any butterfly map browser; I only change the browser class (`#browserClass`).
- The space of the browser: changes are drawn in its UI process, so the tests wait for it to settle (`BlSpace>>#deferAndSettle:`) before looking at the view.

## Main API
- The tests only.
"
Class {
	#name : 'MiButterflyMapBrowserBlTest',
	#superclass : 'MiAbstractButterflyMapBrowserTest',
	#category : 'MooseIDE-Bloc-Tests-ButterflyMap',
	#package : 'MooseIDE-Bloc-Tests',
	#tag : 'ButterflyMap'
}

{ #category : 'running' }
MiButterflyMapBrowserBlTest >> browserClass [

	^ MiButterflyMapBrowserBl
]

{ #category : 'tests' }
MiButterflyMapBrowserBlTest >> testBeCentralNode [
	"The browser draws the map of the entity of the node instead"

	| model central client view |
	model := FamixStModel new.
	central := FamixStClass new
		           name: 'Central';
		           mooseModel: model;
		           yourself.
	client := FamixStClass new
		          name: 'Client';
		          mooseModel: model;
		          yourself.
	FamixStInheritance new
		subclass: client;
		superclass: central;
		mooseModel: model.
	browser followEntities: { central }.
	browser space deferAndSettle: [ ].
	browser centralEntity: client.
	browser space deferAndSettle: [ ].
	view := browser view.
	self assert: ((view boxes collect: [ :each | view nodeOf: each ]) detect: [ :each | each isCentral ]) entity identicalTo: client
]

{ #category : 'tests' }
MiButterflyMapBrowserBlTest >> testFollowEntityDrawsTheMap [
	"The central entity gets a box, in the UI process of the space"

	| entity |
	entity := FamixStClass new
		          name: 'Central';
		          mooseModel: FamixStModel new;
		          yourself.
	browser followEntities: { entity }.
	browser space deferAndSettle: [ ].
	self assert: (browser view boxes collect: [ :each | (browser view nodeOf: each) entity ] as: Array) equals: { entity }
]

{ #category : 'tests' }
MiButterflyMapBrowserBlTest >> testMiSelectedEntitiesWithSelection [
	"The entities selected in the map"

	| model central client |
	model := FamixStModel new.
	central := FamixStClass new
		           name: 'Central';
		           mooseModel: model;
		           yourself.
	client := FamixStClass new
		          name: 'Client';
		          mooseModel: model;
		          yourself.
	FamixStInheritance new
		subclass: client;
		superclass: central;
		mooseModel: model.
	browser followEntities: { central }.
	browser space deferAndSettle: [
			| view |
			view := browser view.
			view selectNodes: { ((view boxes collect: [ :each | view nodeOf: each ]) detect: [ :each | each entity == client ]) } ].
	self assert: browser miSelectedEntities asArray equals: { client }
]

{ #category : 'tests' }
MiButterflyMapBrowserBlTest >> testMiSelectedEntitiesWithoutSelection [
	"The central entity"

	| entity |
	entity := FamixStClass new
		          name: 'Central';
		          mooseModel: FamixStModel new;
		          yourself.
	browser followEntities: { entity }.
	browser space deferAndSettle: [ ].
	self assert: browser miSelectedEntities asArray equals: { entity }
]
