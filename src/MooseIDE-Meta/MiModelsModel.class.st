"
I am the model of MiModelsBrowser.

Purpose: keep the list of Moose models shown in the browser (the models of the Moose root, #availableMooseModels), the selected model, and the settings of model import.

Collaborators:
- browser: MiModelsBrowser, whose toolbar is updated when the selection changes;
- MooseModel root, the installed models;
- the settings: filter stubs, create a cache, and automatic import of dropped files (defaults on my class side).

Invariants:
- #entities answers the list of models;
- #selected is the Moose model selected in the list (itself a collection of entities), or nil when none;
- #miSelectedEntities always answers a collection: the selected Moose model, or empty when none is selected.

Main API:
- #entities, #entities:, #updateMooseModelsList, #availableMooseModels;
- #selected, #selected:, #selectedModel, #currentMooseModel, #miSelectedEntities;
- settings: #hasSettings, #modelImportIsAutomatic, #shouldCreateCache.
"
Class {
	#name : 'MiModelsModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'selected',
		'shouldFilterStubs',
		'shouldCreateCache',
		'modelImportIsAutomatic'
	],
	#category : 'MooseIDE-Meta-ModelsBrowser',
	#package : 'MooseIDE-Meta',
	#tag : 'ModelsBrowser'
}

{ #category : 'settings management' }
MiModelsModel class >> defaultConfiguration [

	^ MiModelsSettingsConfiguration new
		  shouldCreateCache: self defaultShouldCreateCache;
		  filterStubs: self defaultFilterStubs;
		  modelImportIsAutomatic: self defaultModelImportIsAutomatic;
		  yourself
]

{ #category : 'settings management' }
MiModelsModel class >> defaultFilterStubs [

	^ true
]

{ #category : 'settings management' }
MiModelsModel class >> defaultModelImportIsAutomatic [

	^ false
]

{ #category : 'settings management' }
MiModelsModel class >> defaultShouldCreateCache [

	^ false
]

{ #category : 'updating' }
MiModelsModel >> allModelRootBrowser [

	^ browser application allBrowsers: MiModelsBrowser
]

{ #category : 'accessing' }
MiModelsModel >> availableMooseModels [

	^ MooseModel root entities
]

{ #category : 'settings management' }
MiModelsModel >> currentConfiguration [

	^ MiModelsSettingsConfiguration new
		  shouldCreateCache: shouldCreateCache;
		  filterStubs: shouldFilterStubs;
		  modelImportIsAutomatic: modelImportIsAutomatic;
		  yourself
]

{ #category : 'accessing' }
MiModelsModel >> currentMooseModel [

	^ self selected
]

{ #category : 'settings management' }
MiModelsModel >> defaultConfiguration [

	^ self class defaultConfiguration
]

{ #category : 'accessing' }
MiModelsModel >> entitiesForActions [
	"The actions work on the selected Moose model, without its stubs when they are filtered (see #selectedModel). My #entities are models, not entities to act on: with no selection there is nothing to act on"

	^ self selectedModel
]

{ #category : 'testing' }
MiModelsModel >> hasSettings [

	^ true
]

{ #category : 'initialization' }
MiModelsModel >> initialize [

	super initialize.
	entities := self availableMooseModels
]

{ #category : 'initialization' }
MiModelsModel >> initializeSettings [

	shouldCreateCache := self class defaultShouldCreateCache.
	shouldFilterStubs := self class defaultFilterStubs.
	modelImportIsAutomatic := self class defaultModelImportIsAutomatic
]

{ #category : 'accessing' }
MiModelsModel >> miSelectedEntities [
	"The selected Moose model, itself a collection of entities; empty when none is selected"

	^ selected ifNil: [ #(  ) ]
]

{ #category : 'settings' }
MiModelsModel >> modelImportIsAutomatic [

	^ modelImportIsAutomatic
]

{ #category : 'accessing' }
MiModelsModel >> selected [

	^ selected
]

{ #category : 'accessing' }
MiModelsModel >> selected: aMooseModel [

	selected := aMooseModel.
	browser updateToolbar
]

{ #category : 'accessing' }
MiModelsModel >> selectedModel [
	"The selected Moose model, without its stubs when they are filtered. Empty when no model is selected"

	self selected ifNil: [ ^ #(  ) ].
	shouldFilterStubs ifFalse: [ ^ self selected ].
	^ (self selected reject: [ :each | each isStub ]) asMooseGroup
]

{ #category : 'settings management' }
MiModelsModel >> settingsPresenterExtent [
	"Large extent because checkboxes are large"

	^ 475 @ 250
]

{ #category : 'settings' }
MiModelsModel >> shouldCreateCache [

	^ shouldCreateCache
]

{ #category : 'settings management' }
MiModelsModel >> updateFromConfiguration: aConfiguration [

	shouldCreateCache := aConfiguration shouldCreateCache.
	shouldFilterStubs := aConfiguration filterStubs.
	modelImportIsAutomatic := aConfiguration modelImportIsAutomatic
]

{ #category : 'updating' }
MiModelsModel >> updateMooseModelsList [

	entities := self availableMooseModels.
	browser listOfMooseModels: entities
]
