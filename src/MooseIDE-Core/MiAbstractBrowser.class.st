"
I am the superclass of all MooseIDE browsers. I connect a browser to the buses of the MooseIDE application: the browser receives entities from the buses it follows and propagates its selected entities to them.

My toolbar offers:
- radio buttons to choose the receiving mode: Follow, Freeze or Highlight;
- buttons to inspect and propagate the current selection, and to tag the selected entities;
- a help button that shows the class comment of the browser (its first paragraph is also the help of the menu item).

Collaborators:
- the model (MVC sense, not Moose model), a subclass of MiAbstractModel, in slot specModel. The class-side #newModel creates it, and #setModelBeforeInitialization: attaches it and tells it its browser;
- MiBus: the buses I follow (#followBus:, #unfollowBus:). #receiveEntity: dispatches a received entity according to the receiving mode (MiFollowMode, MiFreezeMode, MiHighlightMode);
- MiApplication: knows all the opened browsers and buses.

Invariants:
- by convention, the model of MiXyzBrowser is MiXyzModel; it keeps the displayed entities (#entities) and the selected ones (#miSelectedItem);
- I am abstract; a concrete browser must at least implement #canFollowEntity:; its #followEntities: overrides call super first;

Main API, to override in concrete browsers:
Instance side:
- #canFollowEntity: which entities the browser accepts;
- #followEntities: what to do with the collection of entities received in Follow mode (here: update the window title and pass them to the model with #entities:);
- #canHighlight and #highlightEntity: the Highlight mode behavior;
- #miSelectedItem: the entity (or entities) to propagate, usually asked to the model;
- #canTagEntities, #canPropagate, #hasSettings: options of the toolbar.
Class side:
- #newModel: the model of the browser;
- #title: the window title;
- #isInMooseMenu (and #buildMenuItemIn:) to appear in the Moose menu, built from the browsers of the front-end of the application;
- #specificFrontEndClass: the front-end that alone offers the browser, because it depends on that front-end's graphics library (MiRoassalFrontEnd, MiBlocFrontEnd); nil, the default, for a browser common to all the front-ends;
- #browserName: the name a front-end offers it under (its menu label); the versions of a tool for two front-ends share it;
- #open, #openOnEntities: to open a browser.
Spec methods: #initializePresenters, #defaultLayout, ...

Comment concrete browsers as follows: a first paragraph describing the browser purpose (shown as help of the menu item), then:
- Accepted entities: entities accepted and associated behavior;
- Highlight: highlight behavior;
- Propagate: propagated entities;
then Collaborators, Invariants and Main API.
"
Class {
	#name : 'MiAbstractBrowser',
	#superclass : 'MiPresenter',
	#instVars : [
		'buses',
		'receivingMode',
		'specModel',
		'miToolbar',
		'toolbarCommandGroup'
	],
	#category : 'MooseIDE-Core-Browser',
	#package : 'MooseIDE-Core',
	#tag : 'Browser'
}

{ #category : 'commands' }
MiAbstractBrowser class >> actionsCommandGroupFor: aPresenter [
	"displayedOnrightSide, therefore in reverse order"

	^ CmCommandGroup forSpec
		  name: 'Actions';
		  register:
			  (MiPropagateMenuCommand forSpecContext: aPresenter)
				  beDisplayedOnRightSide;
		  register:
			  (MiPropagateCommand forSpecContext: aPresenter)
				  beDisplayedOnRightSide;
		  register:
			  (MiInspectCommand forSpecContext: aPresenter)
				  beDisplayedOnRightSide
]

{ #category : 'accessing' }
MiAbstractBrowser class >> allBrowsers [

	^ self allSubclasses reject: #isAbstract
]

{ #category : 'menu' }
MiAbstractBrowser class >> allBrowsersMenuRoot: aRootMenu action: aBlock [
	"An item for each browser of the front-end of the application, run with aBlock"

	(self currentApplication frontEnd browserClasses sortAscending: #menuPriority) do: [ :browserClass |
		browserClass buildItemInMenu: aRootMenu action: aBlock ].

	^ aRootMenu
]

{ #category : 'keymaps' }
MiAbstractBrowser class >> browserKey [

	"Override with a character to be used after m (for Moose) to open your browser"

	^ nil
]

{ #category : 'front-end' }
MiAbstractBrowser class >> browserName [
	"The name under which a front-end offers me (MiFrontEnd>>#browserNamed:), shown in the Moose menu. The versions of a tool for different front-ends have the same name"

	^ self menuLabel
]

{ #category : 'world menu' }
MiAbstractBrowser class >> browsersMenuOn: aBuilder [
	"The Moose menu: an item for each browser of the front-end of the application that goes in it (#isInMooseMenu), each built by its class (#buildMenuItemIn:)"

	<worldMenu>
	self currentApplication frontEnd menuBrowserClasses do: [ :each | each buildMenuItemIn: aBuilder ]
]

{ #category : 'commands' }
MiAbstractBrowser class >> buildCommandsGroupWith: aPresenter forRoot: rootCommandGroup [

	rootCommandGroup
		register:
			(MiReceivingModeCommand asCommandGroupForSpecContext: aPresenter);
		register: (MiEditBusCommand forSpecContext: aPresenter);
		register:
			(MiHelpCommand forSpecContext: aPresenter) beDisplayedOnRightSide;
		register: (self actionsCommandGroupFor: aPresenter)
]

{ #category : 'commands' }
MiAbstractBrowser class >> buildExtensionCommandsWith: aPresenter forRoot: rootCommandGroup [

	aPresenter canTagEntities ifTrue: [
		rootCommandGroup register: (self taggingCommandGroupFor: aPresenter) ].

	aPresenter hasSettings ifTrue: [
		rootCommandGroup register:
			(MiSettingsCommand forSpecContext: aPresenter)
				beDisplayedOnRightSide ].

	aPresenter hasVisualization ifTrue: [
		rootCommandGroup register:
			(MiExportVisualizationCommand forSpecContext: aPresenter)
				beDisplayedOnRightSide ]
]

{ #category : 'menu' }
MiAbstractBrowser class >> buildItemInMenu: aMenuGroupPresenter action: aBlock [

	self isAbstract ifTrue: [ ^ self ].

	aMenuGroupPresenter addItem: [ :item |
		item
			name: self title;
			action: [ aBlock cull: self ];
			help: self helpMessage;
			icon: self menuIcon ]
]

{ #category : 'world menu' }
MiAbstractBrowser class >> buildMenuItemIn: aBuilder [

	"Method used in subclasses"

	^ (aBuilder item: self menuItem)
		  parent: self menuParent;
		  label: self menuLabel;
		  icon: self menuIcon;
		  help: self helpMessage;
		  order: self menuPriority;
		  action: [ self open ];
		  keyText: self keyText;
		  yourself
]

{ #category : 'world menu' }
MiAbstractBrowser class >> buildMenuItemIn: aBuilder action: aBlock [
	"Method used in subclasses"

	^ (aBuilder item: self menuItem)
		  parent: self menuParent;
		  label: self menuLabel;
		  icon: self menuIcon;
		  help: self helpMessage;
		  order: self menuPriority;
		  action: aBlock;
		  keyText: self keyText;
		  yourself
]

{ #category : 'accessing' }
MiAbstractBrowser class >> defaultPreferredExtent [

	^ 500 @ 400
]

{ #category : 'world menu' }
MiAbstractBrowser class >> famixMenuRoot [

	^ #Famix
]

{ #category : 'front-end' }
MiAbstractBrowser class >> frontEndClass [
	"The browser class opened when I am asked to open: chosen by the front-end of the application, myself by default"

	^ self currentApplication frontEnd browserClassFor: self
]

{ #category : 'world menu' }
MiAbstractBrowser class >> helpMessage [

	^ self comment ifNil: [ '' ] ifNotNil: [ :comment |
		  String streamContents: [ :s |
			  comment lineIndicesDo: [ :start :end :ignored |
				  start = (end + 1) ifTrue: [ "stop at empty line" ^ s contents ].
				  start = 1 ifFalse: [ s nextPut: Character cr ].
				  start to: end do: [ :i | s nextPut: (comment at: i) ] ] ] ]
]

{ #category : 'testing' }
MiAbstractBrowser class >> isAbstract [ 
	^ self == MiAbstractBrowser
]

{ #category : 'world menu' }
MiAbstractBrowser class >> isInMooseMenu [
	"Whether the front-end of the application puts me in the Moose menu (#browsersMenuOn:)"

	^ false
]

{ #category : 'keymaps' }
MiAbstractBrowser class >> keyText [

	^ self browserKey ifNotNil: [ :aCharacter |
		  'M, {1}' format: { aCharacter asUppercase } ]
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuCodeToolsPriority [

	^ 20
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuCommandOn: aBuilder [
	"Library > Famix > Old browsers"

	<worldMenu>
	(aBuilder item: self oldBrowserMenuRoot)
		parent: self famixMenuRoot;
		icon: self menuIcon;
		order: self menuOldBrowsersPriority
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuIcon [

	^ self iconNamed: self menuIconName
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuIconName [

	"Override if needed"

	^ #blank
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuItem [

	self subclassResponsibility
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuLabel [

	"Override if necessary"

	^ self title
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuMainToolsPriority [

	^ 0
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuMetaToolsPriority [

	^ 40
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuOldBrowsersPriority [

	^ 200
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuParent [

	"Override if necessary"

	^ self mooseMenuRoot
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuPharoToolsPriority [

	^ 30
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuPriority [

	^ 100
]

{ #category : 'world menu' }
MiAbstractBrowser class >> menuVisualizationToolsPriority [

	^ 10
]

{ #category : 'menu' }
MiAbstractBrowser class >> miBrowsersMenuPresenter [

	^ self
		  allBrowsersMenuRoot: SpMenuPresenter new
		  action: [ :browserClass | browserClass open ]
]

{ #category : 'world menu' }
MiAbstractBrowser class >> mooseMenuRoot [

	^ #Moose
]

{ #category : 'instance creation' }
MiAbstractBrowser class >> new [

	^ self on: self newModel
]

{ #category : 'world menu' }
MiAbstractBrowser class >> newBrowser: aBrowserClass [

	aBrowserClass open
]

{ #category : 'instance creation' }
MiAbstractBrowser class >> newModel [
	"Override to return a model (in the MVC sense) for your browser"

	^ nil
]

{ #category : 'world menu' }
MiAbstractBrowser class >> oldBrowserMenuRoot [

	^ #'Old browsers'
]

{ #category : 'instance creation' }
MiAbstractBrowser class >> open [

	^self openRunning: [ :browser | browser followBus: self currentApplication defaultBus]
]

{ #category : 'keymaps' }
MiAbstractBrowser class >> openKeyMap [

	^ self browserKey ifNotNil: [
		  KMKeymap shortcut: self shortcut action: [ self open ] ]
]

{ #category : 'instance creation' }
MiAbstractBrowser class >> openOnEntities: anEntity [

	^self openRunning: [ :browser |
		browser
			receiveEntity: anEntity;
			beFrozen;
			followBus: self currentApplication defaultBus
	]
]

{ #category : 'instance creation' }
MiAbstractBrowser class >> openRunning: aBlock [
	"Open a browser window, then initializes running aBlock (possibly in a separate process)
	 aBlock takes as parameter the new browser.
	 The front-end of the application may open another class instead of me (#frontEndClass)"

	| instance |
	self frontEndClass == self ifFalse: [ ^ self frontEndClass openRunning: aBlock ].
	instance := self on: self newModel.
	instance open.
	instance application scheduleBrowser: instance construction: aBlock.
	^ instance
]

{ #category : 'keymaps' }
MiAbstractBrowser class >> shortcut [

	^ self browserKey ifNotNil: [ :aCharacter |
		  $m shift meta , aCharacter shift meta ]
]

{ #category : 'testing' }
MiAbstractBrowser class >> shouldBuildToolbar [

	^ true
]

{ #category : 'front-end' }
MiAbstractBrowser class >> specificFrontEndClass [
	"The front-end I belong to (a MiFrontEnd subclass), because I depend on its graphics library. nil: I am common to all the front-ends"

	^ nil
]

{ #category : 'commands' }
MiAbstractBrowser class >> taggingCommandGroupFor: aPresenter [

	^ CmCommandGroup forSpec
		  name: 'Tagging';
		  register: (MiTagCommand forSpecContext: aPresenter);
		  register: (MiSelectTagCommand forSpecContext: aPresenter)
]

{ #category : 'accessing' }
MiAbstractBrowser class >> taskbarIcon [
	^MooseIcons mooseIcon

]

{ #category : 'actions' }
MiAbstractBrowser >> beFrozen [

	self receivingMode: MiFreezeMode.
	self updateReceivingModeButtons
]

{ #category : 'window control' }
MiAbstractBrowser >> browserClosed [

	buses do: [ :bus | bus unregisterBrowser: self ]
]

{ #category : 'window control' }
MiAbstractBrowser >> browserCollapsed [

	self beFrozen
]

{ #category : 'window control' }
MiAbstractBrowser >> browserExpanded [
	"should we 'unfroze' ?"
]

{ #category : 'accessing' }
MiAbstractBrowser >> buses [

	^ buses ifNil: [ Set new ]
]

{ #category : 'testing' }
MiAbstractBrowser >> canEditBuses [

	^ true
]

{ #category : 'testing' }
MiAbstractBrowser >> canFollow [

	^ true
]

{ #category : 'testing' }
MiAbstractBrowser >> canFollowEntity: anObject [

	"whether the browser accepts to deal with anObject"

	self subclassResponsibility
]

{ #category : 'testing' }
MiAbstractBrowser >> canHighlight [

	"Override to retrun true if you want to give your browser a highlight behavior. 
	This behavior should be define by overriding #highlightEntity:"

	^ false
]

{ #category : 'testing' }
MiAbstractBrowser >> canPropagate [
	"Ideally we should use miSelectedItemToPropagate but this would make the models browser really slow since it would copy the whole model and reject the stubs each time I am called. So we do not care about checking the stubs here and ask the model for the entities of the actions."

	^ specModel entitiesForActions isNotEmpty
]

{ #category : 'testing' }
MiAbstractBrowser >> canTagEntities [

	^ true
]

{ #category : 'private - for tests' }
MiAbstractBrowser >> closeSettings [
	"to close the settings window when testing
	Should not be used otherwise"

	self hasSettings ifTrue: [ self specModel settings window close ]
]

{ #category : 'layout' }
MiAbstractBrowser >> defaultLayout [

	^ SpBoxLayout newVertical
		  add: #mainPresenter;
		  yourself
]

{ #category : 'buses' }
MiAbstractBrowser >> followBus: aBus [

	(self buses includes: aBus) ifTrue: [
			application defaultBus: aBus.
			^ self ].

	self buses add: aBus.
	aBus registerBrowser: self.
	self window ifNotNil: [ self updateBusButton ].
	self receiveEntity: aBus logger mostRecentEntity.
	application defaultBus: aBus
]

{ #category : 'actions' }
MiAbstractBrowser >> followEntities: aCollection [
	"Receives a collection of entities from the buses (see MiFollowMode) and passes it to my model. Subclasses override me to update their display, calling super first"

	self withWindowDo: [ :window | window title: (self windowTitleFor: aCollection) ].
	specModel entities: aCollection
]

{ #category : 'deprecated' }
MiAbstractBrowser >> followEntity: anEntity [

	self deprecated: 'Use #followEntities:, which receives a collection of entities'.
	self followEntities: anEntity
]

{ #category : 'actions' }
MiAbstractBrowser >> freezeDuring: aBlock [

	| previousMode |
	previousMode := receivingMode.

	receivingMode := MiFreezeMode.

	aBlock ensure: [ receivingMode := previousMode ]
]

{ #category : 'testing' }
MiAbstractBrowser >> hasSettings [

	^ specModel hasSettings
]

{ #category : 'testing' }
MiAbstractBrowser >> hasVisualization [
	
	^ false
]

{ #category : 'highlighting' }
MiAbstractBrowser >> highlightEntity: anEntity [

	"Override to add behavior on highlight. 
	Don't forget to override #canHighlight to return true"

	
]

{ #category : 'initialization' }
MiAbstractBrowser >> initialize [

	super initialize.
	self receivingMode: MiFollowMode.
	buses := Set new
]

{ #category : 'initialization' }
MiAbstractBrowser >> initializeWindow: aMiWindowPresenter [

	super initializeWindow: aMiWindowPresenter.

	self class shouldBuildToolbar ifTrue: [
		aMiWindowPresenter toolbar: self windowToolbar ].

	aMiWindowPresenter
		contextKeyBindings:
			(self class actionsCommandGroupFor: self) asKMCategory;
		whenClosedDo: [ self browserClosed ];
		withAdapterPerformOrDefer: [ :anAdapter |
			self registerToAdapterEvents: anAdapter ]
]

{ #category : 'testing' }
MiAbstractBrowser >> isCollectionOfMooseObjects: aCollection [
	"Whether aCollection received from the buses holds Moose objects. A Moose group or model does, without looking at each element"

	aCollection isMooseObject ifTrue: [ ^ aCollection isCollection ].
	^ aCollection isCollection and: [
		  aCollection isString not and: [
			  aCollection allSatisfy: [ :each | each isMooseObject ] ] ]
]

{ #category : 'testing' }
MiAbstractBrowser >> isMiBrowser [
	^ true
]

{ #category : 'accessing' }
MiAbstractBrowser >> miSelectedItem [
	"The entities selected in the browser, to be propagated. Always a collection, empty when there is nothing to propagate"

	^ specModel miSelectedItem
]

{ #category : 'accessing' }
MiAbstractBrowser >> miSelectedItemToPropagate [
	"Hook to be able to add some filters in the model browser."

	^ specModel entitiesForActions
]

{ #category : 'accessing' }
MiAbstractBrowser >> model [

	self
		deprecated: 'This is a getter. Lets name it correctly.'
		transformWith: '`@receiver model' -> '`@receiver specModel'.
	^ self specModel
]

{ #category : 'accessing' }
MiAbstractBrowser >> model: anObject [

	self
		deprecated: 'This is a getter. Lets name it correctly.'
		transformWith:
		'`@receiver model: `@arg' -> '`@receiver specModel: `@arg'.
	self specModel: anObject
]

{ #category : 'actions' }
MiAbstractBrowser >> openSettings [

	^ specModel openSettings
]

{ #category : 'accessing' }
MiAbstractBrowser >> propagatableEntitiesIn: anObject [
	"anObject as a collection of entities to propagate, for browsers showing any object (inspector, playground): itself when it is a collection of Moose objects, wrapped when it is a single Moose object, empty otherwise"

	(anObject isMooseObject and: [ anObject isCollection not ]) ifTrue: [ ^ { anObject } ].
	(anObject isCollection and: [ anObject isString not and: [ anObject allSatisfy: [ :each | each isMooseObject ] ] ]) ifTrue: [
		^ anObject ].
	^ #(  )
]

{ #category : 'actions' }
MiAbstractBrowser >> propagateToOtherBrowser: browserClass [

	browserClass openOnEntities: self miSelectedItemToPropagate
]

{ #category : 'private - accessing' }
MiAbstractBrowser >> receiveEntity: anEntity [

	"Entry point to receiving an entity used by MiApplication.
	This method is called when an entity has been propagated on a bus I listen.
	See MiBus>>#globallySelect:"

	receivingMode browser: self actOnEntity: anEntity.
	self updateToolbar
]

{ #category : 'accessing' }
MiAbstractBrowser >> receivingMode [

	^ receivingMode
]

{ #category : 'accessing' }
MiAbstractBrowser >> receivingMode: aReceivingMode [

	receivingMode := aReceivingMode
]

{ #category : 'window control' }
MiAbstractBrowser >> registerToAdapterEvents: anAdapter [

	anAdapter
		when: WindowCollapsed
		do: [ self browserCollapsed ]
		for: self.

	anAdapter when: WindowExpanded do: [ self browserExpanded ] for: self
]

{ #category : 'interactions' }
MiAbstractBrowser >> selectedEntities: aCollection [
	"Called by a visualization when the selection of its canvas changes: I report it to my model"

	specModel selectedEntities: aCollection
]

{ #category : 'accessing' }
MiAbstractBrowser >> selectedTag [

	^ self specModel
		  ifNil: [ nil ]
		  ifNotNil: [ :model | model selectedTag ]
]

{ #category : 'accessing' }
MiAbstractBrowser >> selectedTag: aTag [

	self specModel
		ifNil: [ nil ]
		ifNotNil: [ :model | model selectedTag: aTag ].
	self updateToolbar
]

{ #category : 'initialization' }
MiAbstractBrowser >> setModelBeforeInitialization: aBrowserModel [
	aBrowserModel ifNil: [ ^self ].

	specModel := aBrowserModel.
	specModel browser: self
]

{ #category : 'actions' }
MiAbstractBrowser >> settings [

	self
		deprecated: 'This is not a getter so it should not appear like one'
		transformWith: '`@receiver settings' -> '`@receiver openSettings'.

	self openSettings
]

{ #category : 'accessing' }
MiAbstractBrowser >> specModel [

	^ specModel
]

{ #category : 'accessing' }
MiAbstractBrowser >> specModel: anObject [

	specModel := anObject
]

{ #category : 'accessing' }
MiAbstractBrowser >> tagList [

	^ self specModel
		  ifNil: [ #(  ) ]
		  ifNotNil: [ :model | model tagList ]
]

{ #category : 'accessing' }
MiAbstractBrowser >> tagName [
	^self selectedTag
		ifNil: [ '' ]
		ifNotNil: [ :tag | tag name ]
]

{ #category : 'actions' }
MiAbstractBrowser >> tagSelectedEntities [

	self specModel ifNotNil: [ :model | model tagSelectedEntities ]
]

{ #category : 'private' }
MiAbstractBrowser >> titleObjectFor: someEntities [

	(someEntities isCollection and: [ someEntities isString not ]) ifFalse: [ ^ someEntities ].
	(someEntities isMooseObject and: [ someEntities isMooseModel ]) ifTrue: [ ^ someEntities ].
	^ someEntities size = 1
		  ifTrue: [ someEntities anyOne ]
		  ifFalse: [ someEntities ]
]

{ #category : 'toolbar' }
MiAbstractBrowser >> toolbarCommandGroup [

	^ toolbarCommandGroup ifNil: [ 
		  toolbarCommandGroup := self rootCommandsGroup ]
]

{ #category : 'buses' }
MiAbstractBrowser >> unfollowBus: aBus [

	(self buses includes: aBus) ifFalse: [ ^ self ].
	self buses remove: aBus.
	aBus unregisterBrowser: self.
	self window ifNotNil: [ self updateBusButton ]
]

{ #category : 'toolbar' }
MiAbstractBrowser >> updateBusButton [

	| busEditCommand |
	busEditCommand := self toolbarCommandGroup
		                  commandOrGroupNamed: 'Buses'
		                  ifNone: [ ^ self ].
	busEditCommand presenter ifNil: [ ^ self ].

	busEditCommand presenter
		label: busEditCommand dynamicName;
		help: busEditCommand dynamicDescription.

	busEditCommand updateEnableStatus
]

{ #category : 'toolbar' }
MiAbstractBrowser >> updateReceivingModeButtons [

	(self toolbarCommandGroup commandOrGroupNamed: 'Receiving Mode')
		commands do: [ :cmd | cmd updateIconForMode: self receivingMode ]
]

{ #category : 'toolbar' }
MiAbstractBrowser >> updateReceivingModelToolbarButtons [

	(self toolbarCommandGroup
		 commandOrGroupNamed: 'Receiving Mode'
		 ifNone: [ ^ self ]) commands do: [ :cmd |
			cmd canBeExecuted ifFalse: [
				cmd presenter icon: (cmd icon lighter: 0.4) ] ]
]

{ #category : 'toolbar' }
MiAbstractBrowser >> updateTaggingToolbarButton [

	| tagCommand |
	tagCommand := (self toolbarCommandGroup
		               commandOrGroupNamed: 'Tagging'
		               ifNone: [ ^ self ])
		              commandOrGroupNamed: MiTagCommand defaultName
		              ifNone: [ ^ self ].

	tagCommand presenter ifNil: [ ^ self ].
	tagCommand canBeExecuted ifTrue: [
		tagCommand presenter label: self selectedTag name ].
	tagCommand presenter icon:
		(self application iconForTag: self selectedTag)
]

{ #category : 'toolbar' }
MiAbstractBrowser >> updateToolbar [

	self toolbarCommandGroup allCommands do: [ :cmd |
		cmd updateEnableStatus ].

	self updateReceivingModelToolbarButtons.

	self updateTaggingToolbarButton
]

{ #category : 'accessing' }
MiAbstractBrowser >> windowTitle [

	^ self class title
]

{ #category : 'accessing' }
MiAbstractBrowser >> windowTitleFor: someEntities [
	"Shows the entity when someEntities holds only one (a Moose model is shown as itself)"

	^ String streamContents: [ :stream |
			  stream
				  << self class title;
				  << ' on '.
			  (self titleObjectFor: someEntities) displayStringOn: stream ]
]

{ #category : 'initialization' }
MiAbstractBrowser >> windowToolbar [

	^ self newToolbar
		  fillWith: self toolbarCommandGroup;
		  yourself
]
