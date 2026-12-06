"
I am the tests of the Butterfly map browser that do not depend on the front-end: the tags and the settings. I know no front-end: I use no Roassal or Bloc class.

## Collaborators & Context
- `MiAbstractBrowserTest`: the tests common to every browser.
- My subclasses, one per front-end, give the browser (`#browserClass`) and the tests that depend on how the map is drawn: `MiButterflyMapBrowserRsTest` (Roassal, MooseIDE-Roassal) and `MiButterflyMapBrowserBlTest` (Bloc, MooseIDE-Bloc).

## Assumptions & Invariants
- Abstract (`#isAbstract`): `#browserClass` is a subclass responsibility.

## Main API
- Subclass me for a new front-end and define `#browserClass`.
"
Class {
	#name : 'MiAbstractButterflyMapBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'testing' }
MiAbstractButterflyMapBrowserTest class >> isAbstract [

	^ self == MiAbstractButterflyMapBrowserTest
]

{ #category : 'tests - tags' }
MiAbstractButterflyMapBrowserTest >> testSelectedTagSetAndGet [
	| model entity tag |
	model := FamixRepTestModel new.
	tag := model tagNamed: 'aTag'.
	entity := FamixRepTestClass new name: 'aClass' ; mooseModel: model ; yourself.

	browser followEntities: { entity }.
	browser selectedTag: tag.
	self assert: browser selectedTag equals: tag
]

{ #category : 'tests' }
MiAbstractButterflyMapBrowserTest >> testSettingsAction [

	self assert: browser hasSettings
]
