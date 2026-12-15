"
I display the log of one bus: the entities propagated on it. I am used by the logs browser (MiLogsBrowser), as a page of its notebook, and can also be opened on my own.

Accepted entities: does not apply. When the bus receives an entity, I refresh my list.
Highlight: none.
Propagate: the entities of the selected logs (collections are flattened).
My local toolbar allows to clear the logs, propagate the selected logs again, or remove them; the context menu also allows to inspect them.

Collaborators:
- MiBusLogModel, my model, gives access to the logs of the bus (kept by its logger) and keeps the selected logs;
- the bus I follow; when I follow it (#followBus:), I give its logger to my model;
- MiLogsBrowser, which creates one of me per bus with the class-side #forBus:application:.

Invariants:
- my model gets the logger before I receive the most recent entities of the bus, so the list can be filled;
- I do not tag entities, have no settings and cannot edit buses.
- #miSelectedEntities is not overridden: it is delegated to my model, which holds the selection.

Main API:
- class side: #forBus:application:, #openForBus:application:, #newModel;
- #followEntities: refreshes the list;
- #clearLogs, #removeSelectedLogs, #updateList.
"
Class {
	#name : 'MiBusLogBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'list',
		'localToolbar',
		'localToolbarCommandGroup'
	],
	#category : 'MooseIDE-Core-Logger',
	#package : 'MooseIDE-Core',
	#tag : 'Logger'
}

{ #category : 'adding' }
MiBusLogBrowser class >> buildItemInMenu: aMenuGroupPresenter action: aBlok [
	"Do not appear in menu"

	
]

{ #category : 'instance creation' }
MiBusLogBrowser class >> forBus: aBus application: anApplication [

	^ (self newApplication: anApplication model: self newModel)
		  followBus: aBus;
		  yourself
]

{ #category : 'commands' }
MiBusLogBrowser class >> localToolbarCommandGroupFor: aPresenter [

	^ CmCommandGroup forSpec
		  register: (MiLoggerClearLogsCommand forSpecContext: aPresenter);
		  register: (self propagateCommandFor: aPresenter);
		  register: (MiLoggerRemoveLogCommand forSpecContext: aPresenter)
				  beDisplayedOnRightSide
]

{ #category : 'commands' }
MiBusLogBrowser class >> menuCommandGroupFor: presenter [

	^ CmCommandGroup forSpec beRoot
		  register: (MiInspectCommand forSpecContext: presenter);
		  register: (self propagateCommandFor: presenter);
		  register: (MiLoggerRemoveLogCommand forSpecContext: presenter)
]

{ #category : 'instance creation' }
MiBusLogBrowser class >> newModel [

	^ MiBusLogModel new
]

{ #category : 'instance creation' }
MiBusLogBrowser class >> openForBus: aBus application: anApplication [

	| busLogPresenter |
	busLogPresenter := (self forBus: aBus application: anApplication)
		                   open;
		                   updateToolbars;
		                   yourself.
	busLogPresenter owner title: 'Logs of bus: ' , aBus name.
	^ busLogPresenter
]

{ #category : 'instance creation' }
MiBusLogBrowser class >> openForTests: anApplication [

	| busLogPresenter |
	busLogPresenter := (self forBus: anApplication defaultBus application: anApplication)
		                   open;
		                   updateToolbars;
		                   yourself.
	busLogPresenter owner title: 'Logs of bus: ' , anApplication defaultBus name.
	^ busLogPresenter
]

{ #category : 'commands' }
MiBusLogBrowser class >> propagateCommandFor: presenter [

	| propagateOnThisBus |
	propagateOnThisBus := (MiPropagateCommand forContext: presenter)
		doNotFreezeBrowser;
		asSpecCommand.
	propagateOnThisBus
		beDisplayedOnRightSide;
		name: 'Propagate on this bus'.
	^ propagateOnThisBus
]

{ #category : 'specs' }
MiBusLogBrowser class >> title [ 

	^'Bus log'
]

{ #category : 'testing' }
MiBusLogBrowser >> canEditBuses [

	^ false
]

{ #category : 'testing' }
MiBusLogBrowser >> canFollowEntities: entities [

	^ true
]

{ #category : 'testing' }
MiBusLogBrowser >> canTagEntities [

	^false
]

{ #category : 'actions' }
MiBusLogBrowser >> clearLogs [

	specModel clearLogs.
	self updateList
]

{ #category : 'buses' }
MiBusLogBrowser >> followBus: aBus [
	"The model needs the logger before super, which receives the most recent entities of the bus"

	specModel logger: aBus logger.
	super followBus: aBus
]

{ #category : 'actions' }
MiBusLogBrowser >> followEntities: aCollection [
	"My model computes its entities from the logs of the bus"

	super followEntities: aCollection.
	self updateList
]

{ #category : 'accessing - private tests' }
MiBusLogBrowser >> getDisplayedList [

	^list
]

{ #category : 'testing' }
MiBusLogBrowser >> hasSettings [

	^ false
]

{ #category : 'initialization' }
MiBusLogBrowser >> initializePresenters [

	self layout: (SpBoxLayout newTopToBottom
			 add: (localToolbar := self newToolbar) expand: false;
			 add: (list := self newList);
			 yourself).

	localToolbar fillWith: self localToolbarCommandGroup.

	list
		display: [ :log | log entities mooseName ];
		contextMenu: [ self menuCommandGroup asMenuPresenter ];
		selectionMode: (SpMultipleSelectionMode on: list);
		whenSelectionChangedDo: [
			specModel selectedLogs: list selectedItems.
			self updateToolbars ]
]

{ #category : 'commandGroups' }
MiBusLogBrowser >> localToolbarCommandGroup [

	^ localToolbarCommandGroup ifNil: [ 
		  localToolbarCommandGroup := self class 
			                              localToolbarCommandGroupFor: self ]
]

{ #category : 'accessing' }
MiBusLogBrowser >> logger [

	^ specModel logger
]

{ #category : 'commandGroups' }
MiBusLogBrowser >> menuCommandGroup [

	^ self class menuCommandGroupFor: self
]

{ #category : 'actions' }
MiBusLogBrowser >> removeSelectedLogs [

	specModel removeSelectedLogs.
	self updateList
]

{ #category : 'updating' }
MiBusLogBrowser >> updateList [

	| logs |
	logs := specModel logs.

	list items: logs.

	logs ifEmpty: [ self updateToolbars ]
]

{ #category : 'updating' }
MiBusLogBrowser >> updateLocalToolbar [

	self localToolbarCommandGroup allCommands do: [ :cmd | 
		cmd updateEnableStatus ]
]

{ #category : 'updating' }
MiBusLogBrowser >> updateToolbars [

	self updateLocalToolbar.

	self withWindowDo: [ :window | window presenter updateToolbar ]
]

{ #category : 'accessing' }
MiBusLogBrowser >> windowTitleFor: someEntities [
	"My title does not depend on the received entities"

	^ self windowTitle
]
