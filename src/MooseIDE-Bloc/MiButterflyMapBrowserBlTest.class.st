"
The tests of the butterfly map browser (`MiAbstractButterflyMapBrowserTest`), on its Bloc front-end (`MiButterflyMapBrowserBl`), plus the class opened by the front-end of the application (`MiFrontEnd`, `MiBlocFrontEnd`), the drawing of the followed entity, the selection, and Be central node.

## Collaborators & Context
- `MiAbstractButterflyMapBrowserTest`: the tests of any butterfly map browser; I only change the browser class (`#browserClass`).
- The space of the browser: changes are drawn in its UI process, so the tests wait for it to settle (`BlSpace>>#deferAndSettle:`) before looking at the view.

## Assumptions & Invariants
- The front-end of the application is restored after each test that changes it (`#withFrontEnd:do:`).

## Main API
- The tests only.
"
Class {
	#name : 'MiButterflyMapBrowserBlTest',
	#superclass : 'MiAbstractButterflyMapBrowserTest',
	#category : 'MooseIDE-Bloc-ButterflyMap',
	#package : 'MooseIDE-Bloc',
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
MiButterflyMapBrowserBlTest >> testFrontEndClassInBlocFrontEnd [
	"The Bloc front-end opens me instead of the Roassal map, and opens me as myself"

	self withFrontEnd: MiBlocFrontEnd new do: [
			self assert: MiButterflyMapBrowser frontEndClass identicalTo: self browserClass.
			self assert: self browserClass frontEndClass identicalTo: self browserClass ]
]

{ #category : 'tests' }
MiButterflyMapBrowserBlTest >> testFrontEndClassInRoassalFrontEnd [
	"The Roassal front-end opens the Roassal map"

	self withFrontEnd: MiRoassalFrontEnd new do: [ self assert: MiButterflyMapBrowser frontEndClass identicalTo: MiButterflyMapBrowser ]
]

{ #category : 'tests' }
MiButterflyMapBrowserBlTest >> testMiSelectedItemWithSelection [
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
	self assert: browser miSelectedItem asArray equals: { client }
]

{ #category : 'tests' }
MiButterflyMapBrowserBlTest >> testMiSelectedItemWithoutSelection [
	"The central entity"

	| entity |
	entity := FamixStClass new
		          name: 'Central';
		          mooseModel: FamixStModel new;
		          yourself.
	browser followEntities: { entity }.
	browser space deferAndSettle: [ ].
	self assert: browser miSelectedItem asArray equals: { entity }
]

{ #category : 'running' }
MiButterflyMapBrowserBlTest >> withFrontEnd: aFrontEnd do: aBlock [
	"Run aBlock with aFrontEnd as the front-end of the application, then put back the previous one"

	| app previous |
	app := MiButterflyMapBrowser currentApplication.
	previous := app frontEnd.
	[
		app frontEnd: aFrontEnd.
		aBlock value ] ensure: [ app frontEnd: previous ]
]
