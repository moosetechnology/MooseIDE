"
I am the abstract superclass of the setting presenters that select a subset of a collection of items (e.g. tags, association types), with three radio buttons: All, Custom and None. Custom shows a table with a check box per item.

Collaborators:
- the configuration (a MiAbstractSettingsConfiguration subclass), which holds the available items, the selected ones and, if it stores it, the selection mode (#all, #custom or #none).

Invariants:
- the table is visible only in Custom mode;
- at opening, the mode stored in the configuration is used; if it is not stored (nil), it is guessed from the selection: all items selected gives All, none gives None, otherwise Custom.

Main API, defined by subclasses:
- #allItems, #selectedItems;
- #selectItem:, #unselectItem:, #selectAll, #selectNone: change the selection in the configuration;
- #selectionMode, #selectionMode:: read and store the mode in the configuration;
- optional: #displayItem: (printString by default), #iconColumn (none by default).
"
Class {
	#name : 'MiAbstractSelectableSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'allItemsButton',
		'customItemsButton',
		'table',
		'noItemsButton'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> allItems [

	self subclassResponsibility
]

{ #category : 'layout' }
MiAbstractSelectableSettingPresenter >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		  add: (self newBoxLayoutTopToBottom
				   add: allItemsButton;
				   add: customItemsButton;
				   add: noItemsButton;
				   yourself);
		  add: table;
		  yourself
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> displayItem: anItem [

	^ anItem printString
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> iconColumn [
	"Do nothing by default. Add an icon column if necessary"

	^ nil
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> initializePresenters [

	super initializePresenters.

	table := self newTable.
	table
		hideColumnHeaders;
		addColumn: self tableColumns;
		items: self allItems;
		hide.

	self initializeRadioButtons
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> initializeRadioButtons [

	allItemsButton := self newRadioButton
		                  label: 'All';
		                  help: self help;
		                  yourself.
	customItemsButton := self newRadioButton
		                     label: 'Custom';
		                     help: self help;
		                     yourself.
	noItemsButton := self newRadioButton
		                 label: 'None';
		                 help: self help;
		                 yourself.

	customItemsButton whenActivatedDo: [
			table show.
			self selectionMode: #custom ].
	allItemsButton whenActivatedDo: [
			table hide.
			self selectAll.
			self selectionMode: #all ].
	noItemsButton whenActivatedDo: [
			table hide.
			self selectNone.
			self selectionMode: #none ].
	allItemsButton associatedRadioButtons: {
			customItemsButton.
			noItemsButton }.

	self selectInitialRadioButton
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> selectAll [

	self subclassResponsibility
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> selectInitialRadioButton [
	"Use the choice stored in the configuration (All, Custom or None).
	If it is not stored, guess it from the selected items"

	self selectionMode ifNotNil: [ :mode |
			mode = #none ifTrue: [ noItemsButton toggleState ].
			mode = #custom ifTrue: [ customItemsButton toggleState ].
			^ self ].

	(self selectedItems equalsTo: self allItems) ifFalse: [
			self selectedItems
				ifEmpty: [ noItemsButton toggleState ]
				ifNotEmpty: [ customItemsButton toggleState ] ]
]

{ #category : 'api - selection' }
MiAbstractSelectableSettingPresenter >> selectItem: anObject [

	self subclassResponsibility
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> selectNone [

	self subclassResponsibility
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> selectedItems [

	self subclassResponsibility
]

{ #category : 'accessing' }
MiAbstractSelectableSettingPresenter >> selectionMode [
	"Answer #all, #none or #custom, or nil if the configuration does not store it"

	^ self subclassResponsibility
]

{ #category : 'accessing' }
MiAbstractSelectableSettingPresenter >> selectionMode: aSymbol [

	self subclassResponsibility
]

{ #category : 'initialization' }
MiAbstractSelectableSettingPresenter >> tableColumns [

	| column |
	column := SpCompositeTableColumn new.

	column addColumn: (SpCheckBoxTableColumn new
			 evaluated: [ :anObject | self selectedItems includes: anObject ];
			 onActivation: [ :anObject | self selectItem: anObject ];
			 onDeactivation: [ :anObject | self unselectItem: anObject ];
			 beNotExpandable).

	self iconColumn ifNotNil: [ :iconColumn |
		column addColumn: iconColumn ].

	column addColumn:
		(SpStringTableColumn evaluated: [ :item | self displayItem: item ]).

	^ column
]

{ #category : 'api - selection' }
MiAbstractSelectableSettingPresenter >> unselectItem: anObject [

	self subclassResponsibility
]
