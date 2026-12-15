"
I am the abstract root of the run-time tests of the MooseIDE architectural rules: each of my concrete subclasses checks one rule on the live tools, whereas MiArchitecturalRulesTest checks the source code with Renraku.

Purpose: gather the tools, feed each of them directly (#followEntity:) with the entities of one small Famix model, and run the check on each tool, then fail once naming the failing tools and what they do wrong (e.g. 'browsers do not pass the selection to their model: MiXBrowser (model selection unchanged)').
Collaborators: MiAbstractBrowser and its concrete subclasses of the MooseIDE-* packages (the tools, same definition as MiAbstractArchitecturalRule); MiTestApplication (through MiAbstractApplicationTest); FamixStModel (the fixture).
Invariants: a tool is checked unless my subclass lists it in #exemptions, with one line of reason. A tool accepting none of the fixture entities is reported as a failure, never silently skipped. Browsers opened by a check are closed in #tearDown.
Main API: subclasses implement #checkDescription, #exemptions and #checkTool: (answering nil or the reason of the failure); I provide #tools, #newFixtureModel, #openOn:, #testRule.
Selection helpers shared by the subclasses: #selectIn: (using #selectIn<ToolClassName>: or #selectInVisualizationBrowser:; the Bloc maps share #selectInBlocMapBrowser:), answering the entities expected from the model, and #hasSelectionHelperFor:.
"
Class {
	#name : 'MiArchitecturalRuntimeTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'savedRoot',
		'fixture'
	],
	#category : 'MooseIDE-RenrakuArchitectureRules-Tests',
	#package : 'MooseIDE-RenrakuArchitectureRules-Tests'
}

{ #category : 'testing' }
MiArchitecturalRuntimeTest class >> isAbstract [

	^ self == MiArchitecturalRuntimeTest
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> candidateEntitiesFor: aBrowser [
	"The collections the fixture offers to aBrowser, the homogeneous ones first, then all the entities, then the Moose model itself (for the tools following a model). A tool receives the first one it accepts"

	| kinds |
	kinds := #( #isClass #isMethod #isPackage ) asOrderedCollection.
	self preferredKinds at: aBrowser class name ifPresent: [ :kind |
			kinds
				remove: kind;
				addFirst: kind ].
	^ (kinds collect: [ :kind | (fixture entities select: kind) asArray ]) , {
		  fixture entities asArray.
		  fixture }
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> checkDescription [
	"What a failing tool does wrong, as a short phrase starting the failure message"

	^ self subclassResponsibility
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> checkTool: aBrowser [
	"Check the rule on aBrowser, already opened and fed with entities. Answer nil when it holds, else a few words naming what is violated"

	^ self subclassResponsibility
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> closeBrowsers [
	"Cleanup: close the browsers opened by the checks"

	application browsers copy do: [ :each | each withWindowDo: [ :window | window close ] ]
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> exemptions [
	"The names of the tools not checked, each associated with one line of reason"

	^ self subclassResponsibility
]

{ #category : 'tests' }
MiArchitecturalRuntimeTest >> failureOf: aBrowserClass [
	"Why aBrowserClass violates the rule, nil when it does not"

	| browser |
	[
		browser := self openOn: aBrowserClass.
		browser ifNil: [ ^ 'accepts no entity of the fixture' ].
		^ self checkTool: browser ]
		on: Error
		do: [ :error | ^ 'error: ' , error description printString ]
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> hasSelectionHelperFor: aBrowser [
	"Whether this test knows how to select an item in aBrowser"

	^ (self class canUnderstand: (self helperSelectorFor: aBrowser)) or: [ aBrowser isKindOf: MiAbstractVisualizationBrowser ]
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> helperSelectorFor: aBrowser [

	^ ('selectIn{1}:' format: { aBrowser class name }) asSymbol
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> newFixtureModel [
	"A small Famix model: two packages with three classes, each with an attribute and two methods accessing it. Classes and methods have an in-memory source anchor, and the model a root folder in a memory file system, so that the tools needing sources or files accept its entities"

	| model |
	model := FamixStModel named: 'Fixture'.
	model rootFolder: (FileSystem memory root / 'fixture') ensureCreateDirectory.
	#( #( 'PackageA' #( 'ClassA1' 'ClassA2' ) ) #( 'PackageB' #( 'ClassB1' ) ) ) do: [ :packageSpec |
			| package |
			package := model newPackageNamed: packageSpec first.
			packageSpec second do: [ :className |
					| class attribute |
					class := model newClassNamed: className.
					class parentPackage: package.
					class sourceAnchor: (self newSourceAnchorFor: className).
					attribute := model newAttributeNamed: 'attribute'.
					attribute parentType: class.
					#( 'first' 'second' ) do: [ :selector |
							| method |
							method := model newMethodNamed: selector.
							method parentType: class.
							method sourceAnchor: (self newSourceAnchorFor: selector).
							model newAccess
								accessor: method;
								variable: attribute ] ] ].
	^ model
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> newSourceAnchorFor: aName [
	"An anchor holding its source, needing no file"

	^ FamixStSourceTextAnchor new
		  source: aName , ' source';
		  yourself
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> openOn: aBrowserClass [
	"A browser of aBrowserClass fed with the entities it accepts (#followEntities:), nil when it accepts none of the fixture"

	| browser entities |
	browser := aBrowserClass openForTests: application.
	(self receptionlessTools includes: aBrowserClass name) ifTrue: [ ^ browser ].
	entities := self receivedEntitiesFor: browser.
	entities ifNil: [ ^ nil ].
	browser followEntities: entities.
	^ browser
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> preferredKinds [
	"For the tools whose #canFollowEntities: accepts more than they usefully display: the kind of entity (a selector of the entities) they receive first"

	^ { (#MiCoUsageMapBrowser -> #isMethod) } asDictionary
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> receivedEntitiesFor: aBrowser [
	"The first collection of the fixture that aBrowser accepts, nil when it accepts none"

	^ (self candidateEntitiesFor: aBrowser) detect: [ :each | aBrowser canFollowEntities: each ] ifNone: [ nil ]
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> receptionlessTools [
	"The names of the tools that are not fed with entities: they show the Moose models installed in the root, where #setUp installs the fixture"

	^ #( #MiModelsBrowser )
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectIn: aBrowser [
	"Select one item in the widget of aBrowser with the helper of its class, the shared one for the visualization browsers. Answer the entities expected from the model"

	^ self perform: (self selectionHelperFor: aBrowser) with: aBrowser
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInBlocMapBrowser: aBrowser [
	"The Bloc maps draw in the UI process of their space (MiBlAbstractMapBrowser>>#showTree:): wait for the drawing, then select there the first box, as a click does, and answer its entity"

	| view node |
	aBrowser space deferAndSettle: [ ].
	view := aBrowser view.
	node := view nodeOf: view boxes first.
	aBrowser space deferAndSettle: [ view selectNodes: { node } ].
	^ { node entity }
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiAggregatorBrowser: aBrowser [

	| list |
	list := (aBrowser instVarNamed: 'lstEntities') listPresenter.
	list selectIndex: 1.
	^ { list selectedItem }
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiArchitecturalMapBrowserBl: aBrowser [

	^ self selectInBlocMapBrowser: aBrowser
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiBusLogBrowser: aBrowser [
	"The browser shows what the bus carries, so the entities it was fed are propagated on the bus to get a log to select. The model answers the entities of the selected log, not the log"

	| list |
	application miPropagate: aBrowser specModel entities.
	list := aBrowser instVarNamed: 'list'.
	list selectIndex: 1.
	^ list selectedItem entities
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiButterflyMapBrowserBl: aBrowser [

	^ self selectInBlocMapBrowser: aBrowser
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiCoUsageMapBrowser: aBrowser [
	"The selection of this map is the click on an inner box, not the selection of the canvas"

	| map box |
	map := aBrowser instVarNamed: 'mainPresenter'.
	box := (map canvas shapes first shapes select: #isComposite) first shapes first.
	box announce: (RSMouseLeftClick new
			 shape: box;
			 canvas: map canvas;
			 yourself).
	^ { (map modelForShape: box) }
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiCriticBrowser: aBrowser [

	| tree |
	tree := aBrowser instVarNamed: 'entitiesList'.
	tree selectPath: #( 1 1 ).
	^ { tree selectedItem }
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiDeadCodeBrowser: aBrowser [
	"The dead entities are set in the model as the computation would do, the selection happens in the result list"

	| list |
	aBrowser specModel deadEntities addAll: (self receivedEntitiesFor: aBrowser).
	aBrowser updateDeadEntities.
	list := (aBrowser instVarNamed: 'resultColumn') instVarNamed: 'lstDeadMethods'.
	list selectIndex: 1.
	^ { list selectedItem }
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiMetaBrowser: aBrowser [
	"The model answers the selected class of the metamodel"

	| tree |
	tree := aBrowser instVarNamed: 'entities'.
	tree selectPath: #( 1 ).
	^ { tree selectedItem }
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiModelsBrowser: aBrowser [
	"The model answers the selected Moose model, itself a collection of entities; the browser selects one on opening, so another one is selected"

	| table |
	table := aBrowser instVarNamed: 'modelsTable'.
	table selectItem: (table items detect: [ :each | each ~~ table selectedItem ]).
	^ table selectedItem
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInMiQueriesBrowser: aBrowser [

	| tree |
	tree := aBrowser instVarNamed: 'queryResultTreePresenter'.
	tree selectPath: #( 1 1 ).
	^ { tree selectedItem }
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectInVisualizationBrowser: aBrowser [
	"Select on the Roassal canvas the shape of one entity; answer what the map says is selected"

	| map shape |
	map := aBrowser instVarNamed: 'mainPresenter'.
	shape := map canvas shapes
		         detect: [ :each | each isLine not and: [ (map modelForShape: each) isMooseObject ] ]
		         ifNone: [ self error: 'no shape of the canvas carries an entity' ].
	map canvas setSelectedShapes: (RSGroup with: shape).
	^ map miSelectedEntities
]

{ #category : 'selecting' }
MiArchitecturalRuntimeTest >> selectionHelperFor: aBrowser [

	^ (self class canUnderstand: (self helperSelectorFor: aBrowser))
		  ifTrue: [ self helperSelectorFor: aBrowser ]
		  ifFalse: [ #selectInVisualizationBrowser: ]
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> setUp [

	super setUp.
	savedRoot := MooseModelRoot installedRoot.
	MooseModelRoot resetRoot.
	fixture := self newFixtureModel.
	MooseModel root add: fixture.
	MooseModel root add: (self newFixtureModel
			 name: 'Other';
			 yourself)
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> tearDown [

	MooseModelRoot installRoot: savedRoot.
	self closeBrowsers.
	super tearDown
]

{ #category : 'tests' }
MiArchitecturalRuntimeTest >> testRule [
	"The check holds on every tool not exempted; one failure naming all the others"

	| failures exempted |
	exempted := self exemptions collect: #key.
	failures := OrderedCollection new.
	self tools do: [ :toolClass |
			(exempted includes: toolClass name) ifFalse: [
					(self failureOf: toolClass) ifNotNil: [ :reason |
							failures add: ('{1} ({2})' format: {
										 toolClass name.
										 reason }) ] ] ].
	self assert: failures isEmpty description: [
			'{1}: {2}' format: {
					self checkDescription.
					(', ' join: failures) } ]
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> tools [
	"Every concrete tool of the MooseIDE-* packages, as MiAbstractArchitecturalRule defines a browser, leaving out the browsers defined in test packages"

	^ (MiAbstractBrowser allSubclasses select: [ :each |
			   | packageName |
			   packageName := each package name.
			   each isAbstract not and: [ (packageName beginsWith: 'MooseIDE-') and: [ (packageName endsWith: '-Tests') not ] ] ]) sorted: [
		  :a
		  :b | a name < b name ]
]
