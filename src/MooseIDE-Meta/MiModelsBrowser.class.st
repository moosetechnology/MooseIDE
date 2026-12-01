"
** MooseIDE entry point ** Shows the installed models and allows to install (import) new models. A model file can also be dropped on the browser to import it.

Accepted entities: does not apply.
Highlight: none (it could highlight the model containing the received entity).
Propagate: the selected model.

Collaborators:
- MiModelsModel, my model, keeps the list of models and the selected one, and the import settings;
- modelsTable, the list of the Moose models, filterable;
- the import dialog (#importFromFileUI).

Invariants:
- I do not follow entities (#canFollowEntity: answers false) and do not tag entities: I manipulate models, not entities.

Main API:
- class side: #open, #newModel;
- #miSelectedItem, #miSelectedItemToPropagate;
- #updateList, #importFromFileUI, #handleDropFile:.
"
Class {
	#name : 'MiModelsBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'toolbar',
		'modelsTable'
	],
	#category : 'MooseIDE-Meta-ModelsBrowser',
	#package : 'MooseIDE-Meta',
	#tag : 'ModelsBrowser'
}

{ #category : 'keymaps' }
MiModelsBrowser class >> browserKey [

	^ $m
]

{ #category : 'commands' }
MiModelsBrowser class >> buildModelCommandsGroupWith: presenterInstance [

	^ CmCommandGroup forSpec beRoot
		  register: (MiInspectCommand forSpecContext: presenterInstance);
		  register: (MiPropagateCommand forSpecContext: presenterInstance);
		  register:
			  (MiModelExportCommand asCommandGroupWith: presenterInstance);
		  register:
			  (MiModelUtilityCommand asCommandGroupWith: presenterInstance)
]

{ #category : 'accessing' }
MiModelsBrowser class >> defaultPreferredExtent [

	^ 600 @ 400
]

{ #category : 'instance creation' }
MiModelsBrowser class >> instantiateAndOpen [

	^ super open
]

{ #category : 'testing' }
MiModelsBrowser class >> isModelImporter [
	^true
]

{ #category : 'world menu' }
MiModelsBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiModelsBrowser class >> menuIconName [

	^ #mooseNavigation
]

{ #category : 'world menu' }
MiModelsBrowser class >> menuItem [

	^ #ModelsBrowser
]

{ #category : 'world menu' }
MiModelsBrowser class >> menuPriority [

	^ self menuMainToolsPriority + 2
]

{ #category : 'instance creation' }
MiModelsBrowser class >> newModel [

	^ MiModelsModel new
]

{ #category : 'instance creation' }
MiModelsBrowser class >> open [

	<script>
	^ MiApplication current openCurrentModelsBrowser
]

{ #category : 'as yet unclassified' }
MiModelsBrowser class >> openForTests: aTestApplication [

	<script>
	^ aTestApplication openCurrentModelsBrowser
]

{ #category : 'specs' }
MiModelsBrowser class >> title [

	^ 'Models browser'
]

{ #category : 'accessing' }
MiModelsBrowser >> allModels [

	^specModel entities
]

{ #category : 'window control' }
MiModelsBrowser >> browserClosed [

	super browserClosed.
	self application unregisterModelsBrowser
]

{ #category : 'testing' }
MiModelsBrowser >> canFollowEntity: anObject [
	^ false
]

{ #category : 'testing' }
MiModelsBrowser >> canPropagate [
	"Not based on #entitiesForActions, which copies the whole selected model to reject its stubs each time the toolbar is updated"

	^ specModel miSelectedItem isNotEmpty
]

{ #category : 'testing' }
MiModelsBrowser >> canTagEntities [
	"manipulates models, not entities"
	^false
]

{ #category : 'layout' }
MiModelsBrowser >> defaultLayout [

	^ SpBoxLayout newVertical
		  add: toolbar expand: false;
		  add: modelsTable;
		  yourself
]

{ #category : 'actions' }
MiModelsBrowser >> handleDropFile: aFileReference [

	self specModel modelImportIsAutomatic
		ifTrue: [
		self importFromFileUI handleDropFileAndImport: aFileReference ]
		ifFalse: [
				self importFromFileUI
					openDialog;
					handleDropFile: aFileReference ]
]

{ #category : 'accessing' }
MiModelsBrowser >> importFromFileUI [

	^ MiImportModelFromFileDialog on: self
]

{ #category : 'initialization' }
MiModelsBrowser >> initializeList [

	modelsTable := self newTable.
	self listOfMooseModels: specModel entities.

	modelsTable
		addColumn: (SpStringTableColumn new
				 title: 'Name';
				 sortFunction: #name ascending;
				 evaluated: [ :model | model name ] yourself);
		addColumn: (SpStringTableColumn new
				 title: 'Language';
				 evaluated: [ :model |
					 model sourceLanguage
						 ifNil: [ 'unknown' ]
						 ifNotNil: [ :language | language name ] ];
				 beSortable;
				 yourself);
		addColumn: (SpStringTableColumn new
				 title: 'Number of entities';
				 sortFunction: [ :model | model entities size ] ascending;
				 evaluated: [ :model | model entities size asString ];
				 beSortable;
				 yourself);
		contextMenu: [specModel selected ifNotNil: [  
		(self class buildModelCommandsGroupWith: self) asMenuPresenter ]];
		whenSelectionChangedDo: [ :selected |
		specModel selected: selected selectedItem ];
		activateOnDoubleClick;
		whenActivatedDo: [ self miInspect ]
]

{ #category : 'initialization' }
MiModelsBrowser >> initializePresenters [

	self initializeToolbar.
	self initializeList.
	self selectAModelIfPossible
]

{ #category : 'initialization' }
MiModelsBrowser >> initializeToolbar [

	toolbar := self newToolbar
		           fillWith:
			           (MiImportCommand asCommandGroupForSpecContext: self);
		           beIcons;
		           addItemRight: self refreshToolbarButton;
		           yourself
]

{ #category : 'updating' }
MiModelsBrowser >> listOfMooseModels: aList [

	modelsTable items: aList
]

{ #category : 'actions' }
MiModelsBrowser >> miInspect [
	"Inspects the selected Moose model itself, stubs included, whatever the filter of stubs used when propagating"

	MiInspectorBrowser inspect: specModel miSelectedItem mooseInterestingEntity forBuses: buses
]

{ #category : 'accessing - tests' }
MiModelsBrowser >> modelFilteringList [
	^ modelsTable
]

{ #category : 'initialization' }
MiModelsBrowser >> refreshToolbarButton [

	^ SpToolbarButtonPresenter new
		  icon: (self iconNamed: #smallUpdate);
		  help: 'Refresh list';
		  action: [ self updateList ];
		  yourself
]

{ #category : 'initialization' }
MiModelsBrowser >> selectAModelIfPossible [

	specModel entities ifNotEmpty: [ :list |
		modelsTable selectItem: list first ]
]

{ #category : 'updating' }
MiModelsBrowser >> updateForNewModel: aModel [

	self updateList.
	modelsTable selectItem: aModel.
]

{ #category : 'updating' }
MiModelsBrowser >> updateList [

	specModel updateMooseModelsList.
]
