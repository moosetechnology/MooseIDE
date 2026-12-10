"
I am the abstract superclass of the models (in the MVC sense, not Moose models) of MooseIDE browsers.

Purpose: a model keeps the state of its browser: the entities it displays, the entities selected in it, and the settings of the browser. I also provide the tagging of the entities the actions work on and access to the current Moose model.

Collaborators:
- browser: the MiAbstractBrowser I belong to. It sets itself with #browser:, which also initializes my settings;
- MiAbstractSettingsConfiguration subclasses describe the settings of a model (#defaultConfiguration, #currentConfiguration), edited in a settings window (#openSettings);
- FamixTag: #tagSelectedEntities and #tagEntity:with: put the selected tag (#selectedTag) on entities.

Invariants:
- #entities (an instance variable, always a collection, initially an empty MooseGroup) holds the entities received by the browser: MiAbstractBrowser>>#followEntities: sets it with #entities:. Subclasses override #entities: to compute what they show, calling super;
- #selectedEntities (an instance variable, always a collection, initially empty) holds the entities selected in the browser: the browser reports them with #selectedEntities:. Subclasses may override #selectedEntities: to react to the change, calling super;
- subclasses must implement #miSelectedEntities: only the selected entities, always a collection, empty when nothing is selected (typically #selectedEntities). It must NOT fall back to #entities;
- #entitiesForActions is the one place of the fallback (architectural rule 10): the Inspect, Propagate and Tag actions work on #miSelectedEntities, or on #entities when nothing is selected. A model whose received entities are not what its actions should default to (e.g. dead entities, result of a query) overrides #entitiesForActions, not #miSelectedEntities;
- a model with settings answers true to #hasSettings and implements #initializeSettings, #defaultConfiguration, #currentConfiguration, #updateFromConfiguration: and #settingsPresenterExtent.

Main API:
- #browser:, #entities, #entities:, #selectedEntities, #selectedEntities:, #miSelectedEntities, #entitiesForActions;
- #hasSettings, #openSettings;
- #selectedTag, #selectedTag:, #tagSelectedEntities, #tagList;
- #currentMooseModel, #currentApplication.
"
Class {
	#name : 'MiAbstractModel',
	#superclass : 'Object',
	#instVars : [
		'browser',
		'selectedTag',
		'entities',
		'selectedEntities'
	],
	#category : 'MooseIDE-Core-Browser',
	#package : 'MooseIDE-Core',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiAbstractModel class >> mooseModelOf: aCollection [
	"The Moose model of a collection of received entities: the collection itself when it is a Moose model, nil when it is empty"

	(aCollection isMooseObject and: [ aCollection isMooseModel ]) ifTrue: [ ^ aCollection ].
	aCollection ifEmpty: [ ^ nil ].
	^ aCollection anyOne mooseModel
]

{ #category : 'accessing' }
MiAbstractModel >> browser [

	^ browser
]

{ #category : 'accessing' }
MiAbstractModel >> browser: anObject [

	browser := anObject.
	self initializeSettings
]

{ #category : 'accessing' }
MiAbstractModel >> currentApplication [

	^ browser application
]

{ #category : 'settings management' }
MiAbstractModel >> currentConfiguration [
	"Override to configure with current settings values"

	self subclassResponsibility
]

{ #category : 'accessing' }
MiAbstractModel >> currentMooseModel [

	| anyEntity |
	self entities isEmptyOrNil ifTrue: [ ^ nil ].

	anyEntity := self entities anyOne.
	^ anyEntity isMooseModel
		  ifTrue: [ anyEntity ]
		  ifFalse: [ anyEntity mooseModel ]
]

{ #category : 'accessing' }
MiAbstractModel >> defaultChildrenQuery [

	^ self currentApplication defaultChildrenQuery
]

{ #category : 'settings management' }
MiAbstractModel >> defaultConfiguration [
	"Override to configure with default settings values"

	self subclassResponsibility
]

{ #category : 'accessing' }
MiAbstractModel >> doubleClickAction [
	self shouldBeImplemented.
]

{ #category : 'accessing' }
MiAbstractModel >> entities [
	"The entities displayed by my browser, always a collection (see #entities:)"

	^ entities
]

{ #category : 'accessing' }
MiAbstractModel >> entities: aCollection [
	"Set by MiAbstractBrowser>>#followEntities: with the entities received from the buses. The selection is reset. Subclasses override it to compute what they show from them, calling super"

	entities := aCollection.
	selectedEntities := #(  )
]

{ #category : 'accessing' }
MiAbstractModel >> entitiesForActions [
	"The entities the Inspect, Propagate and Tag actions work on: the selected entities, or all the received entities when none is selected. Always a collection"

	^ self miSelectedEntities ifEmpty: [ self entities ]
]

{ #category : 'testing' }
MiAbstractModel >> hasSettings [

	^ false
]

{ #category : 'initialization' }
MiAbstractModel >> initialize [

	super initialize.
	entities := MooseGroup new.
	selectedEntities := #(  )
]

{ #category : 'initialization' }
MiAbstractModel >> initializeSettings [

	"Override if necessary"
]

{ #category : 'accessing' }
MiAbstractModel >> miSelectedEntities [

	self subclassResponsibility
]

{ #category : 'accessing' }
MiAbstractModel >> mooseModelOf: aCollection [
	"See the class side"

	^ self class mooseModelOf: aCollection
]

{ #category : 'settings management' }
MiAbstractModel >> openSettings [

	^ (MiSettingsPresenter on: self) openDialog
]

{ #category : 'tagging' }
MiAbstractModel >> privateRemoveTag: aTag fromEntity: aMooseEntity [
	"should find the corresponding TagAssociation and remove it and return it
	 does nothing for now"
	
	self flag: #FIXME.
	^FamixTagEntityAssociation
		new
]

{ #category : 'tagging' }
MiAbstractModel >> privateSetTag: aTag onEntity: aMooseEntity [

	^FamixTagEntityAssociation
		newForEntity: aMooseEntity
		tag: aTag.
	
]

{ #category : 'accessing' }
MiAbstractModel >> selectedEntities [
	"The entities selected in the browser, always a collection (empty when none)"

	^ selectedEntities
]

{ #category : 'accessing' }
MiAbstractModel >> selectedEntities: aCollection [
	"The browser reports the entities selected in it"

	selectedEntities := aCollection
]

{ #category : 'tagging' }
MiAbstractModel >> selectedTag [

	^ selectedTag
]

{ #category : 'tagging' }
MiAbstractModel >> selectedTag: aTag [

	selectedTag := aTag
]

{ #category : 'settings management' }
MiAbstractModel >> settingsPresenterExtent [
	"Override to set a custom size"

	^ 350 @ 300
]

{ #category : 'tagging' }
MiAbstractModel >> tagEntity: aMooseEntity with: aTag [

	| tagAssociation |
	(aTag = aMooseEntity) ifTrue: [ ^ self ].
	
	aTag
		ifNil: [
			tagAssociation := self privateRemoveTag: aTag fromEntity: aMooseEntity.
			browser application removeItem: tagAssociation ]
		ifNotNil: [
			"Do not tag twice an entity with the same tag"
			(aMooseEntity hasTag: aTag) ifTrue: [ ^ self ].
			tagAssociation := self privateSetTag: aTag onEntity: aMooseEntity.
			browser application consumeItem: tagAssociation ].

]

{ #category : 'tagging' }
MiAbstractModel >> tagList [

	^ self currentApplication tagListForMooseModel:
		  self currentMooseModel
]

{ #category : 'tagging' }
MiAbstractModel >> tagSelectedEntities [
	"Tag the entities the tag action works on. A nil #selectedTag is a designed state (no tag chosen yet): nothing is tagged"

	| tag |
	(tag := self selectedTag) ifNil: [ ^ self ].

	self entitiesForActions do: [ :each | self tagEntity: each with: tag ]
]

{ #category : 'accessing' }
MiAbstractModel >> toolName [

	^ browser title
]

{ #category : 'settings management' }
MiAbstractModel >> updateFromConfiguration: aConfiguration [
	"Override to update"

	self subclassResponsibility
]
