"
I display the log of one bus: the entities propagated on it. I am used by the logs browser (MiLogsBrowser), as a page of its notebook, and can also be opened on my own.

Accepted entities: does not apply. When the bus receives an entity, I refresh my list.
Highlight: none.
Propagate: the entities of the selected logs (collections are flattened).
My local toolbar allows to clear the logs, propagate the selected logs again, or remove them; the context menu also allows to inspect them.

Collaborators:
- the bus I follow and its logger (#logger), which holds the logs;
- MiLogsBrowser, which creates one of me per bus with the class-side #forBus:application:.

Invariants:
- I have no model: the logs are kept by the bus logger;
- I do not tag entities, have no settings and cannot edit buses.

Main API:
- class side: #forBus:application:, #openForBus:application:;
- #followEntity: refreshes the list; #miSelectedItem;
- #clearLogs, #removeSelectedLog, #updateList.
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

	^ (self newApplication: anApplication)
		  followBus: aBus;
		  yourself
]

{ #category : 'commands' }
MiBusLogBrowser class >> localToolbarCommandsGroupFor: aPresenter [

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

{ #category : 'testing' }
MiBusLogBrowser >> canEditBuses [

	^ false
]

{ #category : 'testing' }
MiBusLogBrowser >> canFollowEntity: anObject [

	^ true
]

{ #category : 'testing' }
MiBusLogBrowser >> canTagEntities [

	^false
]

{ #category : 'actions' }
MiBusLogBrowser >> clearLogs [

	self logger clean.
	self updateList
]

{ #category : 'actions' }
MiBusLogBrowser >> followEntity: anEntity [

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
		display: [ :log | log entity mooseName ];
		contextMenu: [ self menuCommandGroup asMenuPresenter ];
		whenSelectionChangedDo: [ :log | self updateToolbars ]	;
		selectionMode: (SpMultipleSelectionMode on: list)
]

{ #category : 'commandGroups' }
MiBusLogBrowser >> localToolbarCommandGroup [

	^ localToolbarCommandGroup ifNil: [ 
		  localToolbarCommandGroup := self class 
			                              localToolbarCommandsGroupFor: self ]
]

{ #category : 'accessing' }
MiBusLogBrowser >> logger [

	^ self buses anyOne logger
]

{ #category : 'commandGroups' }
MiBusLogBrowser >> menuCommandGroup [

	^ self class menuCommandGroupFor: self
]

{ #category : 'accessing' }
MiBusLogBrowser >> miSelectedItem [

	| flattened |
	flattened := OrderedCollection new.

	list selectedItems ifNotNil: [ :logs |
		logs do: [ :aLog |
			aLog entity isCollection
				ifTrue: [ flattened addAll: aLog entity ] 
				ifFalse: [ flattened add: aLog entity ]
		]
	].

	^ flattened 
]

{ #category : 'actions' }
MiBusLogBrowser >> removeSelectedLog [
	self logger removeLog: (list selectedItems).
	self updateList
]

{ #category : 'updating' }
MiBusLogBrowser >> updateList [

	| logs |
	
	logs := self logger logs.

	list items: logs.
	
	logs
		ifEmpty: [ self updateToolbars ]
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
