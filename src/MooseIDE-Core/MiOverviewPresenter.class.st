"
Shows an overview of the current Midas state:
- All opened browsers
- All buses.

Centralizes bus and browser creation and managment.

"
Class {
	#name : 'MiOverviewPresenter',
	#superclass : 'MiPresenter',
	#instVars : [
		'browsersPage',
		'busesPage',
		'browsersListPresenter',
		'busesListPresenter',
		'mainPresenter',
		'toolbar'
	],
	#category : 'MooseIDE-Core-Overview',
	#package : 'MooseIDE-Core',
	#tag : 'Overview'
}

{ #category : 'height' }
MiOverviewPresenter class >> browsersTabHeight [

	^ self currentApplication browsers size * self toolbarHeight
	  + (self currentApplication browsers size
		   * (1 max: self currentApplication buses size)
		   * self tableLineHeight)
]

{ #category : 'height' }
MiOverviewPresenter class >> busesTabHeight [

	^ self currentApplication buses size * self toolbarHeight
	  + (self currentApplication buses size
		   * (1 max: self currentApplication browsers size)
		   * self tableLineHeight)
]

{ #category : 'height' }
MiOverviewPresenter class >> defaultHeight [

	^ 400
]

{ #category : 'height' }
MiOverviewPresenter class >> emptyBrowserHeight [

	^ 75
]

{ #category : 'height' }
MiOverviewPresenter class >> height [

	^ (self busesTabHeight max: self browsersTabHeight)
	  + self emptyBrowserHeight max: self defaultHeight
]

{ #category : 'world menu' }
MiOverviewPresenter class >> helpMessage [

	^ (self comment lines copyUpTo: '') fold: [ :s1 :s2 | 
		  s1 , Character cr asString , s2 ]
]

{ #category : 'world menu' }
MiOverviewPresenter class >> menuCommandOn: aBuilder [

	<worldMenu>
	(aBuilder item: self menuItem)
		parent: self menuParent;
		label: self menuLabel;
		icon: self menuIcon;
		help: self helpMessage;
		action: [ self open ];
		order: self menuPriority
]

{ #category : 'world menu' }
MiOverviewPresenter class >> menuIcon [

	^ MooseIcons mooseIcon
]

{ #category : 'world menu' }
MiOverviewPresenter class >> menuItem [

	^ #MiOverview
]

{ #category : 'world menu' }
MiOverviewPresenter class >> menuLabel [

	^ self title
]

{ #category : 'world menu' }
MiOverviewPresenter class >> menuParent [

	^ MiAbstractBrowser menuParent
]

{ #category : 'world menu' }
MiOverviewPresenter class >> menuPriority [

	^ MiAbstractBrowser menuMainToolsPriority + 1
]

{ #category : 'specs' }
MiOverviewPresenter class >> open [

	<script>
	self new open
]

{ #category : 'specs' }
MiOverviewPresenter class >> title [

	^ 'MooseIDE Overview'
]

{ #category : 'presenters' }
MiOverviewPresenter >> addBrowser: aMiPresenterClass asPage: aString [

	| spPage |
	spPage := self
		pageNamed: aString
		presenter: [ (aMiPresenterClass owner: self on: aMiPresenterClass newModel)
			followBus: self application defaultBus ;
			yourself ].

	spPage beCloseable.
	
	mainPresenter addPage: spPage.
	^spPage
]

{ #category : 'toolbar' }
MiOverviewPresenter >> browsersMenu [

	^ MiAbstractBrowser miBrowsersMenuPresenter
]

{ #category : 'accessing' }
MiOverviewPresenter >> buses [

	^ self application buses
]

{ #category : 'layout' }
MiOverviewPresenter >> defaultLayout [

	^ SpBoxLayout newVertical
		  spacing: 10;
		  add: toolbar height: self class toolbarHeight;
		  add: mainPresenter;
		  yourself
]

{ #category : 'actions' }
MiOverviewPresenter >> followBus: aBus [

	self updateBusesPage
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializeBrowsersList [

	browsersListPresenter := self newComponentList
		propagateNaturalHeight: true;
		items: self openedBrowsers;
		sortingBlock: [ :a :b | a toolbarLabel < b toolbarLabel ];
		whenSelectionChangedDo: [ :selection |
			selection selectedItem ifNotNil: [ :object | object highlightWindow] ] 
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializeBrowsersPage [

	self initializeBrowsersList.
	
	browsersPage := self
		pageNamed: 'Browsers'
		presenter: [ browsersListPresenter ]
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializeBusesList [

	 busesListPresenter :=  self newComponentList
		  propagateNaturalHeight: true;
		  items: (self application buses collect: [ :bus | MiBusPresenter on: bus ]);
		  sortingBlock: [ :a :b | a toolbarLabel < b toolbarLabel ] 
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializeBusesPage [

	self initializeBusesList.
	busesPage := self pageNamed: 'Buses' presenter: [ busesListPresenter ]
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializeNotebook [

	mainPresenter := self newNotebook.
	
	self initializeBrowsersPage.
	self initializeBusesPage.
	
	mainPresenter addPage: browsersPage.
	mainPresenter addPage: busesPage
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializePresenters [

	self initializeToolbar.
	self initializeNotebook
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializeToolbar [

	toolbar := self newToolbar.

	toolbar add: (MiEditBusCommand forSpecContext: self) buildPresenter.

	toolbar add: (SpToolbarButtonPresenter new
			 icon: MooseIcons mooseIcon;
			 label: 'Open new browser';
			 action: [ self browsersMenu openWithSpecAtPointer ];
			 yourself).

	toolbar addItemRight:
		(MiHelpCommand forSpecContext: self) buildPresenter
]

{ #category : 'initialization' }
MiOverviewPresenter >> initializeWindow: aWindowPresenter [

	super initializeWindow: aWindowPresenter.
	aWindowPresenter initialExtent: 500 @ self class height
]

{ #category : 'presenters' }
MiOverviewPresenter >> openedBrowsers [

	^ self application openedBrowsers asOrderedCollection
		collect: [ :browser | MiBrowserPresenter on: browser ]
]

{ #category : 'presenters' }
MiOverviewPresenter >> pageNamed: aName presenter: aComponentList [
	^ self newNotebookPage
		title: aName;
		presenterProvider: aComponentList;
		yourself
]

{ #category : 'toolbar' }
MiOverviewPresenter >> replaceMenuItemAction: aMenuItem [

	| itemAction |
	itemAction := aMenuItem action.

	aMenuItem action: [ itemAction value ]
]

{ #category : 'actions' }
MiOverviewPresenter >> unfollowBus: aBus [

	self updateBusesPage
]

{ #category : 'actions' }
MiOverviewPresenter >> updateBrowsersListItems [

	browsersListPresenter items: self openedBrowsers
]

{ #category : 'actions' }
MiOverviewPresenter >> updateBusesPage [

	busesListPresenter items:
		(self application buses collect: [ :bus | MiBusPresenter on: bus ])
]
