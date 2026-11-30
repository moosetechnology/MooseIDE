"
Root folder explorer. Allows to explore the root folder of a model (left panel) and shows the entities contained in each file (right panel).

Accepted entities: a Moose model that has a root folder, existing on disk.
Highlight: none (it could highlight the file owning a received entity).
Propagate: the Moose model. Selecting an entity in the right panel propagates it immediately (the browser freezes meanwhile, to not receive it back).

Collaborators:
- MiFilesModel, my model, keeps the Moose model and the selected file;
- tree, the tree of files and folders, and treeEntity, the tree of the entities of the selected file.

Invariants:
- I do not tag entities.

Main API:
- class side: #open, #newModel;
- #followEntities:, #canFollowEntity:, #miSelectedItem;
- #selectFileReference:, #refresh.
"
Class {
	#name : 'MiFilesBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'tree',
		'treeEntity'
	],
	#category : 'MooseIDE-Famix-FilesBrowser',
	#package : 'MooseIDE-Famix',
	#tag : 'FilesBrowser'
}

{ #category : 'world menu' }
MiFilesBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiFilesBrowser class >> menuIconName [

	^ #mooseFolder
]

{ #category : 'world menu' }
MiFilesBrowser class >> menuItem [

	^ #FilesBrowser
]

{ #category : 'world menu' }
MiFilesBrowser class >> menuParent [

	^ self oldBrowserMenuRoot
]

{ #category : 'world menu' }
MiFilesBrowser class >> menuPriority [

	^ self menuOldBrowsersPriority + 3
]

{ #category : 'instance creation' }
MiFilesBrowser class >> newModel [

	^ MiFilesModel new
]

{ #category : 'instance creation' }
MiFilesBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiFilesBrowser class >> title [

	^ 'Files'
]

{ #category : 'testing' }
MiFilesBrowser >> canFollowEntity: anObject [

	^ anObject isMooseObject and: [ 
		  anObject isMooseModel and: [ 
			  anObject rootFolder isNotNil and: [ 
				  anObject rootFolder asFileReference exists ] ] ]
]

{ #category : 'testing' }
MiFilesBrowser >> canTagEntities [ 
	self flag: 'Remove browser ? (issue #810)'.
	^false
]

{ #category : 'initialization' }
MiFilesBrowser >> computeItemsInFileReference: aFileReference [
	"isChildOf: can bug see issue https://github.com/pharo-project/pharo/issues/5720"

	^ (self specModel mooseModel allUsing: FamixTFileAnchor)
		  select: [ :anchor |
				  anchor element isClass and: [
						  anchor element isAnonymousClass not and: [
							  anchor fileReference canonicalize isChildOf:
								  self specModel fileReference ] ] ]
		  thenCollect: [ :anchor | anchor element ]
]

{ #category : 'initialization' }
MiFilesBrowser >> connectPresenters [
	super connectPresenters.
	tree whenSelectionChangedDo: [ :selected |
		( selected selectedItem isNotNil and: 
		[ selected selectedItem hasChildren] ) 
			ifTrue: [
				self selectFileReference: selected selectedItem.
				treeEntity roots: (self computeItemsInFileReference: self specModel fileReference) ] ] 
]

{ #category : 'layout' }
MiFilesBrowser >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		  add: tree;
		  add: treeEntity;
		  yourself
]

{ #category : 'actions' }
MiFilesBrowser >> followEntities: aMooseModel [
	"I only follow Moose models (see #canFollowEntity:)"

	super followEntities: aMooseModel.
	self selectFileReference: specModel mooseModel rootFolder asFileReference.
	self updateWindowTitle
]

{ #category : 'initialization' }
MiFilesBrowser >> initializePresenters [

	self initializeTreeTable.
	treeEntity := self newTreeTable.
	treeEntity
		addColumn: (SpCompositeTableColumn new
				 addColumn: ((SpImageTableColumn evaluated: #mooseIcon)
						  width: 20;
						  yourself);
				 addColumn: (SpStringTableColumn evaluated: #name);
				 yourself);
		children: [ :aClass | aClass containedEntities asOrderedCollection ];
		beMultipleSelection;
		beResizable.

	treeEntity whenSelectionChangedDo: [ :selected |
			selected selectedItems ifNotEmpty: [
				self freezeDuring: [ selected selectedItem mooseInterestingEntity miPropagateOn: self buses ] ] ]
]

{ #category : 'initialization' }
MiFilesBrowser >> initializeTreeTable [
	tree := self newTable.
	tree
		addColumn:
			(SpCompositeTableColumn new
				addColumn:
					(SpStringTableColumn evaluated: [ :fileRef |
						(fileRef isChildOf: self specModel fileReference)
							ifTrue: [ fileRef basename ] ifFalse: [ '..' ] ]);
				yourself);
		beResizable
]

{ #category : 'accessing' }
MiFilesBrowser >> miSelectedItem [
	"The Moose model of the files, itself a collection of entities"

	^ specModel mooseModel ifNil: [ #(  ) ]
]

{ #category : 'refreshing' }
MiFilesBrowser >> refresh [

	tree items: { self specModel fileReference parent }
		, self specModel fileReference directories
		, self specModel fileReference files
]

{ #category : 'actions' }
MiFilesBrowser >> selectFileReference: aFileReference [

	self specModel fileReference: aFileReference.
	self refresh
]

{ #category : 'refreshing' }
MiFilesBrowser >> updateWindowTitle [

	self withWindowDo: [ :window |
			window title:
				self class title , ' of ' , self specModel mooseModel name
				, ' model' ]
]
