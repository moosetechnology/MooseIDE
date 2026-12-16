"
I am the common fixture of the tests of the Bloc architectural map: a Famix model with two packages, and Class1 (in package1) inheriting from Class2 and Class3 (both in package2).

## Collaborators & Context
- `MiAbstractApplicationTest`: installs a `MiTestApplication` for the duration of each test.
- `MiArchitecturalMapModel` and its Bloc browser (`#blocMapModel`), `MiBlArchiTreeBuilder` (`#tree`).
- Subclasses: `MiBlArchitecturalMapTreeTest` (the tree) and `MiBlArchiVisualizationTest` (its drawing).

## Assumptions & Invariants
- I am abstract (`#isAbstract`): I hold no tests.
- Each test gets a fresh model from `#setUp`. `#tree` builds a new tree on each send, all nodes collapsed.
- The Bloc browsers made by `#blocMapModel` are never opened, but their Bloc space is (`SpBlSpaceInMorphPresenter` shows it at once): `blocBrowsers` keeps them, and `#tearDown` closes their spaces. Left open, these spaces keep running in the background, and Toplo errors there fail later tests.

## Main API
- `#blocMapModel`: a map model of the two packages, on a Bloc browser whose space is closed at the end of the test.
- `#tree`: a `MiBlArchiTreeBuilder` built from the Bloc browser's map model.
- `#tagNamed:color:on:`: a new `FamixTag` of the model, on an entity.
- `#treeWithTags:`: like `#tree`, with these tags shown (set through the map settings configuration, custom tags mode).
"
Class {
	#name : 'MiBlAbstractArchitecturalMapTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'package1',
		'package2',
		'class1',
		'class2',
		'class3',
		'blocBrowsers'
	],
	#category : 'MooseIDE-Bloc-Tests-ArchitecturalMap',
	#package : 'MooseIDE-Bloc-Tests',
	#tag : 'ArchitecturalMap'
}

{ #category : 'testing' }
MiBlAbstractArchitecturalMapTest class >> isAbstract [

	^ self == MiBlAbstractArchitecturalMapTest
]

{ #category : 'running' }
MiBlAbstractArchitecturalMapTest >> blocMapModel [
	"A map model of the two packages, with its Bloc browser (the model asks it its layouts). The browser is never opened, but its Bloc space is (SpBlSpaceInMorphPresenter shows it at once, and only the deletion of its window closes it): #tearDown closes it"

	| mapModel |
	mapModel := MiBlArchitecturalMapBrowser newModel.
	MiBlArchitecturalMapBrowser on: mapModel.
	mapModel entities: {
			package1.
			package2 } asMooseGroup.
	blocBrowsers add: mapModel browser.
	^ mapModel
]

{ #category : 'running' }
MiBlAbstractArchitecturalMapTest >> setUp [

	| model |
	super setUp.
	blocBrowsers := OrderedCollection new.
	model := FamixStModel new.
	package1 := FamixStPackage new
		            name: 'package1';
		            mooseModel: model;
		            yourself.
	package2 := FamixStPackage new
		            name: 'package2';
		            mooseModel: model;
		            yourself.
	class1 := FamixStClass new
		          name: 'Class1';
		          parentPackage: package1;
		          mooseModel: model;
		          yourself.
	class2 := FamixStClass new
		          name: 'Class2';
		          parentPackage: package2;
		          mooseModel: model;
		          yourself.
	class3 := FamixStClass new
		          name: 'Class3';
		          parentPackage: package2;
		          mooseModel: model;
		          yourself.
	FamixStInheritance new
		subclass: class1;
		superclass: class2;
		mooseModel: model.
	FamixStInheritance new
		subclass: class1;
		superclass: class3;
		mooseModel: model
]

{ #category : 'running' }
MiBlAbstractArchitecturalMapTest >> tagNamed: aString color: aColor on: anEntity [
	"A new tag of the model, on anEntity"

	| tag |
	tag := FamixTag new
		       name: aString;
		       color: aColor;
		       mooseModel: anEntity mooseModel;
		       yourself.
	tag tagEntity: anEntity.
	^ tag
]

{ #category : 'running' }
MiBlAbstractArchitecturalMapTest >> tearDown [
	"Close the Bloc spaces of the browsers made by #blocMapModel: left open, they keep running in the background, and Toplo errors there (skins, focus) fail later tests"

	blocBrowsers do: [ :each | each space close ].
	super tearDown
]

{ #category : 'running' }
MiBlAbstractArchitecturalMapTest >> tree [

	^ MiBlArchiTreeBuilder new
		  mapModel: self blocMapModel;
		  build;
		  yourself
]

{ #category : 'running' }
MiBlAbstractArchitecturalMapTest >> treeWithTags: someTags [
	"The tree of the Bloc browser's map model when someTags are shown (set as in the map settings: custom tags)"

	| mapModel |
	mapModel := self blocMapModel.
	mapModel updateFromConfiguration: (mapModel currentConfiguration
			 tagsMode: #custom;
			 tags: someTags;
			 yourself).
	^ MiBlArchiTreeBuilder new
		  mapModel: mapModel;
		  build;
		  yourself
]
