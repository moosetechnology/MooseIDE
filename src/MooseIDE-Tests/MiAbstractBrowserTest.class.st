Class {
	#name : 'MiAbstractBrowserTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'browser',
		'entityToSelect',
		'settingsWindow',
		'otherBrowser'
	],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'testing' }
MiAbstractBrowserTest class >> isAbstract [
	^ self == MiAbstractBrowserTest
]

{ #category : 'running' }
MiAbstractBrowserTest >> anEntity: aName [

	^FamixStClass new
		name: aName
]

{ #category : 'tests - actions' }
MiAbstractBrowserTest >> assertFollowActionFor: aMooseObject [
	"Override to test follow action"

	self skip
]

{ #category : 'tests - actions' }
MiAbstractBrowserTest >> assertHighlightActionFor: aMooseObject [
	"Override to test highlight action"

	self skip
]

{ #category : 'running' }
MiAbstractBrowserTest >> browserClass [

	^ self subclassResponsibility
]

{ #category : 'running' }
MiAbstractBrowserTest >> bus [

	^ self application defaultBus
]

{ #category : 'running' }
MiAbstractBrowserTest >> defaultEntityToSelect [

	^ FamixStModel new newClassNamed: 'TestClass'
]

{ #category : 'running' }
MiAbstractBrowserTest >> miToolbarFreezeCommand [

	^ ((browser toolbarCommandGroup decoratedGroup entries detect: [ :ent |
		    ent isGroup and: [ ent decoratedGroup name = 'Receiving Mode' ] ])
		   decoratedGroup entries detect: [ :btnCmd |
		   btnCmd name = 'Freeze' ])
]

{ #category : 'running' }
MiAbstractBrowserTest >> mooseObjects [

	^ { 
		  MooseEntity new.
		  MooseGroup new.
		  (MooseModel with: MooseEntity new) entities asMooseGroup.
		  MooseModel new.
		  (MooseModel with: MooseEntity new) }
]

{ #category : 'running' }
MiAbstractBrowserTest >> populateBrowser: mooseModel [
	"Some abstract tests require the browser to 'contain' propagated entity(-ies).
	 For example to be able to retreive the current MooseModel.
	 But some browsers expect a single entity and others a collection of entities.
	 This method assumes a single entity is required. It should be overriden when this is not the case"

	mooseModel add: (FamixStClass new name: 'AClass').
	browser followEntities: { mooseModel entities anyOne }.

]

{ #category : 'running' }
MiAbstractBrowserTest >> receiveEntityToSelect [

	browser receiveEntity: entityToSelect
]

{ #category : 'running' }
MiAbstractBrowserTest >> setUp [

	super setUp.

	application defaultBus: self bus.
	browser := self browserClass openForTests: application.
	entityToSelect := self defaultEntityToSelect
]

{ #category : 'running' }
MiAbstractBrowserTest >> settingNamed: aName [

	^ browser specModel instVarNamed: aName
]

{ #category : 'running' }
MiAbstractBrowserTest >> settingNamed: aName setValue: anObject [

	browser specModel instVarNamed: aName put: anObject
]

{ #category : 'running' }
MiAbstractBrowserTest >> tearDown [

	browser ifNotNil: [ browser withWindowDo: [ :window | window close ] ].
	otherBrowser ifNotNil: [ otherBrowser withWindowDo: [ :window | window close ] ].

	self application deleteBus: self bus.

	settingsWindow ifNotNil: [ settingsWindow close ].

	super tearDown
]

{ #category : 'tests' }
MiAbstractBrowserTest >> testActivateActionButtons [

	browser actionButtons do: [ :button | self deny: button isEnabled ].

	self receiveEntityToSelect.

	browser actionButtons do: [ :button | self assert: button isEnabled ]
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testBrowserHasATitle [

	self deny: browser window title equals: SpPresenter title
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnEmptyBus [

	| newBrowser |
	self
		shouldnt: [ 
			newBrowser := self browserClass openForTests: self application.
			newBrowser window close ]
		raise: Error
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnEmptyMooseGroup [

	| newBrowser |
	self application miPropagate: MooseGroup new.
	self
		shouldnt: [ 
			newBrowser := self browserClass openForTests: self application.
			newBrowser window close ]
		raise: Error
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnEmptyMooseModel [

	| newBrowser |
	self application miPropagate: MooseModel new.
	self
		shouldnt: [ 
			newBrowser := self browserClass openForTests: self application.
			newBrowser window close ]
		raise: Error
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnMooseEntity [

	| newBrowser |
	self application miPropagate: MooseEntity new.
	self
		shouldnt: [
				newBrowser := self browserClass openForTests: self application.
				newBrowser window close ]
		raise: Error
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnMooseGroup [

	| newBrowser |
	self application miPropagate: (MooseModel with: MooseEntity new) entities asMooseGroup.
	self
		shouldnt: [
				newBrowser := self browserClass openForTests: self application.
				newBrowser window close ]
		raise: Error
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnMooseModel [

	| newBrowser |
	self application miPropagate: (MooseModel with: MooseEntity new).
	self
		shouldnt: [
				newBrowser := self browserClass openForTests: self application.
				newBrowser window close ]
		raise: Error
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnNil [

	| newBrowser |
	self application miPropagate: nil.
	self
		shouldnt: [
				newBrowser := self browserClass openForTests: self application.
				newBrowser window close ]
		raise: Error
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testCanOpenOnObject [

	| newBrowser |
	self application miPropagate: Object new.
	self
		shouldnt: [
				newBrowser := self browserClass openForTests: self application.
				newBrowser window close ]
		raise: Error
]

{ #category : 'tests - settings' }
MiAbstractBrowserTest >> testCanOpenSettings [

	browser hasSettings ifFalse: [ ^ self skip ].

	"This should not raise an error"
	settingsWindow := browser openSettings
]

{ #category : 'tests - tags' }
MiAbstractBrowserTest >> testCanTagEntities [
	"this is the default. Overrides in tools that cannot tag entities"

	self assert: browser canTagEntities
]

{ #category : 'tests - tags' }
MiAbstractBrowserTest >> testDefaultSelectedTagIsNil [

	self assert: browser selectedTag isNil
]

{ #category : 'tests - receiving' }
MiAbstractBrowserTest >> testDoNotPropagateWhenReceivingInFollowMode [

	browser privateReceivingMode: MiFollowMode.
	self mooseObjects do: [ :object | 
		browser receiveEntity: object.
		self assertEmpty: self bus logger logs ]
]

{ #category : 'tests - receiving' }
MiAbstractBrowserTest >> testDoNotPropagateWhenReceivingInFreezeMode [

	browser privateReceivingMode: MiFreezeMode.
	self mooseObjects do: [ :object | 
		browser receiveEntity: object.
		self assertEmpty: self bus logger logs ]
]

{ #category : 'tests - receiving' }
MiAbstractBrowserTest >> testDoNotPropagateWhenReceivingInHighlightMode [

	browser privateReceivingMode: MiHighlightMode.
	self mooseObjects do: [ :object | 
		browser receiveEntity: object.
		self assertEmpty: self bus logger logs ]
]

{ #category : 'tests - buses' }
MiAbstractBrowserTest >> testFollowBus [

	self assertCollection: browser buses hasSameElements: { self bus }.
	self assert: (self bus browsers includes: browser).

	self assert: browser busButton label equals: 'Bus: Test'
]

{ #category : 'tests - buses' }
MiAbstractBrowserTest >> testFollowBusSetsDefaultBus [

	self assert: browser application defaultBus name equals: 'Test' .

	browser application busNamed: 'aNewBus'.
	self assert: browser application defaultBus name equals: 'aNewBus' .

	browser application busNamed: 'Test'.
	self assert: browser application defaultBus name equals: 'aNewBus' .
	
	browser followBus: (browser application busNamed: 'Test').
	self assert: browser application defaultBus name equals: 'Test' .
	
	
]

{ #category : 'tests - buses' }
MiAbstractBrowserTest >> testFollowBusTriggersSelectEntity [

	| propagatedEntity |
	propagatedEntity := MooseEntity new.

	browser stub.

	self application miPropagate: propagatedEntity.

	browser followBus: self bus.
	browser should receive receiveEntity: propagatedEntity
]

{ #category : 'tests - actions' }
MiAbstractBrowserTest >> testFollowEntity [

	browser privateReceivingMode: MiFollowMode.
	self mooseObjects do: [ :mooseObject |
			self application miPropagate: mooseObject.
			self assertFollowActionFor: mooseObject ]
]

{ #category : 'tests - buses' }
MiAbstractBrowserTest >> testFollowOtherBus [

	| otherBus oldDefaultBus |
	oldDefaultBus := self bus.
	otherBus := self application busNamed: 'Other bus'.
	browser followBus: otherBus.

	self assertCollection: browser buses hasSameElements: { 
			self bus.
			oldDefaultBus }.

	self assert: (oldDefaultBus browsers includes: browser).
	self assert: (self bus browsers includes: browser).

	self assert: browser busButton label equals: '2 buses'
]

{ #category : 'tests - receiving' }
MiAbstractBrowserTest >> testFreezeOnCollapse [

	browser privateReceivingMode: MiFollowMode.
	self assert: browser receivingMode equals: MiFollowMode.
	browser window minimize.
	self assert: browser receivingMode equals: MiFreezeMode.
]

{ #category : 'tests' }
MiAbstractBrowserTest >> testHelpHasSomeInformation [

	self assert:
		(browser class comment includesSubstring: 'Accepted entities:')
]

{ #category : 'tests - actions' }
MiAbstractBrowserTest >> testHighlightEntity [

	browser privateReceivingMode: MiHighlightMode.
	self mooseObjects do: [ :mooseObject |
			self application miPropagate: mooseObject.
			self assertHighlightActionFor: mooseObject ]
]

{ #category : 'tests - receiving' }
MiAbstractBrowserTest >> testPropagateToOtherBrowser [
	"checking that can propagate to another browser.
	MiExportBrowser for example"

	self receiveEntityToSelect.
	
	browser canPropagate ifFalse: [ self skip ].

	browser propagateToOtherBrowser: MiExportBrowser.
	
	otherBrowser := browser application browsers
		detect: [ :br | br class = MiExportBrowser ]
		ifNone: [ nil ].

	self assert: otherBrowser isNotNil.
	
	browser miSelectedItemToPropagate isCollection 
		ifTrue: [
			self
				assertCollection: otherBrowser miSelectedItem
				hasSameElements: browser miSelectedItemToPropagate
		]
		ifFalse: [
			self assert: otherBrowser miSelectedItem size equals: 1.
			self assert: otherBrowser miSelectedItem anyOne equals: browser miSelectedItemToPropagate
		]

]

{ #category : 'tests - tags' }
MiAbstractBrowserTest >> testSelectedTagSetAndGet [

	browser canTagEntities ifFalse: [ self skip ]
	"Override to use test"
]

{ #category : 'tests - settings' }
MiAbstractBrowserTest >> testSettingsAction [
	"must be redefined in browsers that do have settings"

	self deny: browser hasSettings description: 'By default, browsers are assumed having no setting. If this is a mistake, redefine #testSettingsAction in the test class'
]

{ #category : 'tests - settings' }
MiAbstractBrowserTest >> testSettingsClickCancel [

	browser hasSettings ifFalse: [ ^ self skip ].

	settingsWindow := browser openSettings.
	settingsWindow triggerCancelAction
]

{ #category : 'tests - settings' }
MiAbstractBrowserTest >> testSettingsClickOK [

	browser hasSettings ifFalse: [ ^ self skip ].

	settingsWindow := browser openSettings.
	settingsWindow triggerOkAction
]

{ #category : 'tests - settings' }
MiAbstractBrowserTest >> testSettingsClickReset [

	browser hasSettings ifFalse: [ ^ self skip ].

	settingsWindow := browser openSettings.
	settingsWindow presenter resetToDefault
]

{ #category : 'tests - receiving' }
MiAbstractBrowserTest >> testShowingFreezeWhenClicked [

	self
		assert: self miToolbarFreezeCommand iconName
		equals: 'radioButtonUnselected'.
	self assert: browser receivingMode name equals: #MiFollowMode.

	self miToolbarFreezeCommand presenter click.

	self
		assert: self miToolbarFreezeCommand iconName
		equals: 'radioButtonSelected'.
		
	self assert: browser receivingMode name equals: #MiFreezeMode.
]

{ #category : 'tests - tags' }
MiAbstractBrowserTest >> testTagMenuListsTags [
	"The tags are defined in the 'current MooseModel'
	 To find this model, one of its entities need to be propagated to the browser
	 But some browsers expect a _collection_ of entities. for these one, the test must be redefined"
	| mooseModel |

	browser canTagEntities ifFalse: [ self skip ].

	mooseModel := FamixStModel new.
	self populateBrowser: mooseModel.

	self assert: browser tagList size equals: 0.
	mooseModel tagNamed: 'blah'.
	self assert: browser tagList size equals: 1
	
]

{ #category : 'tests - buses' }
MiAbstractBrowserTest >> testUnfollowBus [

	browser unfollowBus: self bus.

	self assertEmpty: browser buses.
	self deny: (self bus browsers includes: browser).

	self assert: browser busButton label equals: 'No bus'
]

{ #category : 'tests - closing' }
MiAbstractBrowserTest >> testWindowClosedAction [

	browser window close.
	self deny: (self bus browsers includes: browser).
	self deny: (self application browsers includes: browser)
]

{ #category : 'tests - opening' }
MiAbstractBrowserTest >> testWindowOpeningAction [

	self assert: (self bus browsers includes: browser).
	self assert: (self application browsers includes: browser)
]
