Class {
	#name : 'MiModelsBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#instVars : [
		'savedRoot',
		'inspector'
	],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiModelsBrowserTest >> browserClass [

	^ MiModelsBrowser
]

{ #category : 'running' }
MiModelsBrowserTest >> browserModelsTable [

	^browser instVarNamed: #modelsTable
]

{ #category : 'running' }
MiModelsBrowserTest >> defaultEntityToSelect [

	^ super defaultEntityToSelect anyOne mooseModel
]

{ #category : 'running' }
MiModelsBrowserTest >> importDialog [
	"The dialog the models browser opens to import a file"

	^ browser importFromFileUI
]

{ #category : 'running' }
MiModelsBrowserTest >> newModel: aString [

	| model |

	model := FamixStModel named: aString.
	MooseModel root add: model.

	^ model
]

{ #category : 'running' }
MiModelsBrowserTest >> newModelWithAClass: aString [
	"A model not yet installed, as an import creates it"

	| model |
	model := FamixStModel named: aString.
	model newClassNamed: 'AClass'.
	^ model
]

{ #category : 'running' }
MiModelsBrowserTest >> receiveEntityToSelect [

	entityToSelect install. 
	browser updateForNewModel: entityToSelect
]

{ #category : 'running' }
MiModelsBrowserTest >> setUp [

	savedRoot := MooseModelRoot installedRoot.
	MooseModelRoot resetRoot.
	super setUp
]

{ #category : 'running' }
MiModelsBrowserTest >> stModelFile [

	"Creating an in-memory JSON file containing a class from FamixStModel"

	| file |

	file := FileSystem workingDirectory / 'stModel.json'.

	file writeStreamDo: [ :stream |
		(FamixStModel new
			 newClassNamed: 'AClass';
			 yourself) exportToJSONStream: stream ].

	^ file
]

{ #category : 'running' }
MiModelsBrowserTest >> tearDown [

	MooseModelRoot installRoot: savedRoot.

	inspector ifNotNil: [ inspector withWindowDo: #close ].

	super tearDown
]

{ #category : 'tests - tags' }
MiModelsBrowserTest >> testCanTagEntities [

	self deny: browser canTagEntities
]

{ #category : 'tests' }
MiModelsBrowserTest >> testDisplayImportModelDialogTitle [

	| dialog |
	dialog := browser importFromFileUI.
	[self assert: dialog title equals: 'Import model from file']
		ensure: [ dialog delete].



	
]

{ #category : 'tests' }
MiModelsBrowserTest >> testFilterStubsSettingsWithStub [

	| newModel |
	self assertEmpty: browser miSelectedItemToPropagate.

	newModel := self newModel: 'aModel'.
	(newModel newClassNamed: 'Class1') isStub: true.
	(newModel newClassNamed: 'Class2') isStub: false.

	self settingNamed: #shouldFilterStubs setValue: false.

	browser updateForNewModel: newModel.

	self assert: browser miSelectedItemToPropagate size equals: 2
]

{ #category : 'tests' }
MiModelsBrowserTest >> testFilterStubsSettingsWithoutStub [

	| newModel |

	self assertEmpty: browser miSelectedItemToPropagate.

	newModel := self newModel: 'aModel'.
	(newModel newClassNamed: 'Class1') isStub: true.
	(newModel newClassNamed: 'Class2') isStub: false.

	browser updateForNewModel: newModel.

	self assert: browser miSelectedItemToPropagate size equals: 1.
	self
		assert: browser miSelectedItemToPropagate anyOne name
		equals: 'Class2'
]

{ #category : 'tests - propagation' }
MiModelsBrowserTest >> testFirstImportOfOneWrappedModelIsPropagated [

	| model |
	model := self newModelWithAClass: 'first'.

	self importDialog importModelStep2Install: (MiMooseModelsWrapper models: { model }).

	self assert: self bus logger logs size equals: 1.
	self assertCollection: self bus logger mostRecentEntities asOrderedCollection hasSameElements: model entities
]

{ #category : 'tests - propagation' }
MiModelsBrowserTest >> testFirstImportOfSeveralModelsIsNotPropagated [

	self importDialog importModelStep2Install: (MiMooseModelsWrapper models: {
				 (self newModelWithAClass: 'first').
				 (self newModelWithAClass: 'second') }).

	self assert: MooseModel root size equals: 2.
	self assertEmpty: self bus logger logs
]

{ #category : 'tests - propagation' }
MiModelsBrowserTest >> testFirstImportedModelIsPropagated [

	| model |
	model := self newModelWithAClass: 'first'.

	self importDialog importModelStep2Install: model.

	self assert: self bus logger logs size equals: 1.
	self assertCollection: self bus logger mostRecentEntities asOrderedCollection hasSameElements: model entities
]

{ #category : 'tests' }
MiModelsBrowserTest >> testHandleDropFileImportsModel [

	| file deadline |
	file := self stModelFile.

	self assertEmpty: browser specModel entities.

	self settingNamed: #modelImportIsAutomatic setValue: true.
	browser handleDropFile: file.

	"The import runs in a background process: wait until it finishes, for 5 seconds at most.
	 Also need to update list manually because only browsers in MiApplication are updated
	 and this one is in MiApplicationTest"
	deadline := DateAndTime now + 5 seconds.
	[
		[
			browser updateList.
			browser specModel entities isEmpty and: [ DateAndTime now < deadline ] ] whileTrue: [ 50 milliSeconds wait ] ] ensure: [ file delete ].

	self assert: browser specModel entities size equals: 1
]

{ #category : 'tests - propagation' }
MiModelsBrowserTest >> testImportedModelIsNotPropagatedWhenModelsExist [

	self newModel: 'existing'.

	self importDialog importModelStep2Install: (self newModelWithAClass: 'second').

	self assertEmpty: self bus logger logs
]

{ #category : 'tests' }
MiModelsBrowserTest >> testMiInspectCommand [

	| newModel |
	newModel := self newModel: 'aModel'.
	newModel newClass.
	browser updateForNewModel: newModel.

	browser miInspect.

	self assert: browser application browsers size equals: 2. "browser + a MiInspectorBrowser"
	inspector := browser application browsers detect: [ :b |
		             b class = MiInspectorBrowser ].

	self assert: inspector miSelectedEntities equals: newModel
]

{ #category : 'tests' }
MiModelsBrowserTest >> testMiInspectCommandWithoutStubFilter [

	| newModel |
	newModel := self newModel: 'aModel'.
	newModel newClass.
	browser updateForNewModel: newModel.

	self settingNamed: #shouldFilterStubs setValue: false.

	browser miInspect.

	self assert: browser application browsers size equals: 2. "browser + a MiInspectorBrowser"
	inspector := browser application browsers detect: [ :b |
		             b class = MiInspectorBrowser ].

	self assert: inspector miSelectedEntities equals: newModel
]

{ #category : 'tests' }
MiModelsBrowserTest >> testMiSelectedEntities [

	| newModel |
	self assertEmpty: browser miSelectedEntities.

	newModel := self newModel: 'aModel'.
	browser updateForNewModel: newModel.

	self assert: browser miSelectedEntities identicalTo: newModel
]

{ #category : 'tests' }
MiModelsBrowserTest >> testNewMooseModelIsSelected [

	| newModel |
	newModel := self newModel: 'model'.
	browser updateForNewModel: newModel.

	self assert: self browserModelsTable selectedItem equals: newModel
]

{ #category : 'tests' }
MiModelsBrowserTest >> testOnlyOneBrowserCanBeOpened [

	| browser2 |
	browser2 := self browserClass openForTests: self application.
	self assert: browser2 identicalTo: browser
]

{ #category : 'tests - opening' }
MiModelsBrowserTest >> testSettingsAction [

	self assert: browser hasSettings
]

{ #category : 'tests' }
MiModelsBrowserTest >> testUpdateForNewModel [

	| newModel |
	newModel := self newModel: 'model'.
	browser updateForNewModel: newModel.

	self assert: browser specModel entities size equals: 1.
	self assert: browser specModel selected equals: newModel
]

{ #category : 'tests' }
MiModelsBrowserTest >> testUpdateList [

	self newModel: 'model'.
	browser updateList.

	self assert: browser specModel entities size equals: 1.
	self assert: browser specModel selected isNil.

]

{ #category : 'tests' }
MiModelsBrowserTest >> testWithCacheSettingNoCache [
	"Importing by default is without cache"

	| newModel |
	newModel := self newModel: 'aModel'.
	(newModel newClassNamed: 'Class1').
	(newModel newClassNamed: 'Class2').

	browser importFromFileUI importModelStep2Install: newModel.

	self assert: (newModel cacheAt: FamixTClass ifAbsent: [ true ] ifPresent: [:cache | cache isEmpty ])
]

{ #category : 'tests' }
MiModelsBrowserTest >> testWithCacheSettingWithCache [

	| newModel |
	newModel := self newModel: 'aModel'.
	newModel newClassNamed: 'Class1'.
	newModel newClassNamed: 'Class2'.

	self settingNamed: #shouldCreateCache setValue: true.
	browser importFromFileUI importModelStep2Install: newModel.

	self assert: (newModel
			 cacheAt: FamixTClass
			 ifAbsent: [ false ]
			 ifPresent: [ :cache | cache isEmpty not ])
]
