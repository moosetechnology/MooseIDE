"
I am the tests of the Architectural map browser that do not depend on the front-end: the selection without selected shapes, the tags and the settings. I know no front-end: I use no Roassal or Bloc class.

## Collaborators & Context
- `MiAbstractBrowserTest`: the tests common to every browser.
- My subclasses, one per front-end, give the browser (`#browserClass`) and the tests that depend on how the map is drawn: `MiArchitecturalMapBrowserRsTest` (Roassal, MooseIDE-Roassal) and `MiBlArchitecturalMapBrowserTest` (Bloc, MooseIDE-Bloc).

## Assumptions & Invariants
- Abstract (`#isAbstract`): `#browserClass` is a subclass responsibility.
- `#setUp` creates three classes of a FamixSt model (entity1, entity2, entity3), the entities the tests give to the browser.

## Main API
- Subclass me for a new front-end and define `#browserClass`.
"
Class {
	#name : 'MiAbstractArchitecturalMapBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#instVars : [
		'entity1',
		'entity2',
		'entity3'
	],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'testing' }
MiAbstractArchitecturalMapBrowserTest class >> isAbstract [

	^ self == MiAbstractArchitecturalMapBrowserTest
]

{ #category : 'running' }
MiAbstractArchitecturalMapBrowserTest >> setUp [
	| model |
	super setUp.
	
	model := FamixStModel new.
	entity1 := FamixStClass new name: 'class1' ; mooseModel: model ; yourself.
	entity2 := FamixStClass new name: 'class2' ; mooseModel: model ; yourself.
	entity3 := FamixStClass new name: 'class3' ; mooseModel: model ; yourself.

]

{ #category : 'tests' }
MiAbstractArchitecturalMapBrowserTest >> testMiSelectedEntitiesWithoutSelection [
	"miSelectedEntities is empty, the actions work on all entities"

	browser followEntities: {
			entity1.
			entity2.
			entity3 }.

	self assertEmpty: browser miSelectedEntities.
	self assertCollection: browser specModel entitiesForActions hasSameElements: {
			entity1.
			entity2.
			entity3 }
]

{ #category : 'tests - tags' }
MiAbstractArchitecturalMapBrowserTest >> testSelectedTagSetAndGet [
	| tag |
	tag := entity1 mooseModel tagNamed: 'aTag'.
	browser followEntities: { entity1 . entity2 . entity3 }.
	browser selectedTag: tag.

	self assert: browser selectedTag equals: tag
]

{ #category : 'tests' }
MiAbstractArchitecturalMapBrowserTest >> testSettingsAction [

	self assert: browser hasSettings
]

{ #category : 'tests' }
MiAbstractArchitecturalMapBrowserTest >> testSettingsAvailableLayouts [

	self assert: browser specModel availableMapLayouts isNotEmpty.
	self assert: (browser specModel availableMapLayouts includes: browser specModel layout)
]

{ #category : 'tests' }
MiAbstractArchitecturalMapBrowserTest >> testSettingsCanBeSavedAsSTON [
	"The Save button of the settings writes the configuration with STON.
	It must only contain plain settings (no live browser, no blocks)."

	| configuration |
	configuration := browser specModel currentConfiguration.
	self shouldnt: [ STON toString: configuration ] raise: Error
]

{ #category : 'tests' }
MiAbstractArchitecturalMapBrowserTest >> testSettingsDefaultLayout [

	self assert: browser specModel layout equals: browser defaultMapLayout
]

{ #category : 'tests' }
MiAbstractArchitecturalMapBrowserTest >> testSettingsKeepNoneChoiceAfterSaveAndLoad [
	"Choosing None for dependencies and tags must still be None after Save and Load,
	even when the map has no dependency types or tags to choose from"

	| configuration loaded |
	configuration := browser specModel currentConfiguration.
	configuration
		associationTypesMode: #none;
		associationTypes: OrderedCollection new;
		tagsMode: #none;
		tags: OrderedCollection new.

	loaded := STON fromString: (STON toString: configuration).

	self assert: loaded associationTypesMode equals: #none.
	self assert: loaded tagsMode equals: #none.
	self assert:
		((MiAssociationTypesSettingPresenter on: loaded) instVarNamed: #noItemsButton) state.
	self assert:
		((MiTagsSettingPresenter on: loaded) instVarNamed: #noItemsButton) state
]
