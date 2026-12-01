"
I am the abstract root of the run-time tests of the MooseIDE architectural rules: each of my concrete subclasses checks one rule on the live tools, whereas MiArchitecturalRulesTest checks the source code with Renraku.

Purpose: gather the tools, feed each of them with the entities of one small Famix model, and run the check on each tool, then fail once naming the failing tools and what they do wrong (e.g. 'browsers do not pass the selection to their model: MiXBrowser (model selection unchanged)').
Collaborators: MiAbstractBrowser and its concrete subclasses of the MooseIDE-* packages (the tools, same definition as MiAbstractArchitecturalRule); MiTestApplication and its bus (through MiAbstractApplicationTest); FamixStModel (the fixture).
Invariants: a tool is checked unless my subclass lists it in #exemptions, with one line of reason. A tool accepting none of the fixture entities is reported as a failure, never silently skipped. Browsers opened by a check are closed in #tearDown.
Main API: subclasses implement #checkDescription, #exemptions and #checkTool: (answering nil or the reason of the failure); I provide #tools, #newFixtureModel, #openOn:, #testRule.
"
Class {
	#name : 'MiArchitecturalRuntimeTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'savedRoot',
		'fixture'
	],
	#category : 'MooseIDE-ArchitecturalRules-Tests',
	#package : 'MooseIDE-ArchitecturalRules-Tests'
}

{ #category : 'testing' }
MiArchitecturalRuntimeTest class >> isAbstract [

	^ self == MiArchitecturalRuntimeTest
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> candidateEntitiesFor: aBrowser [
	"The collections the fixture offers to aBrowser, the homogeneous ones first, then all the entities. A tool receives the first one it accepts"

	| kinds |
	kinds := #( #isClass #isMethod #isPackage ) asOrderedCollection.
	self preferredKinds at: aBrowser class name ifPresent: [ :kind |
			kinds
				remove: kind;
				addFirst: kind ].
	^ (kinds collect: [ :kind | (fixture entities select: kind) asArray ]) , { fixture entities asArray }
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
		do: [ :error | ^ 'error: ' , error messageText printString ]
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> newFixtureModel [
	"A small Famix model: two packages with three classes, each with an attribute and two methods accessing it"

	| model |
	model := FamixStModel named: 'Fixture'.
	#( #( 'PackageA' #( 'ClassA1' 'ClassA2' ) ) #( 'PackageB' #( 'ClassB1' ) ) ) do: [ :packageSpec |
			| package |
			package := model newPackageNamed: packageSpec first.
			packageSpec second do: [ :className |
					| class attribute |
					class := model newClassNamed: className.
					class parentPackage: package.
					attribute := model newAttributeNamed: 'attribute'.
					attribute parentType: class.
					#( 'first' 'second' ) do: [ :selector |
							| method |
							method := model newMethodNamed: selector.
							method parentType: class.
							model newAccess
								accessor: method;
								variable: attribute ] ] ].
	^ model
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> openOn: aBrowserClass [
	"A browser of aBrowserClass fed through the bus with the entities it accepts, nil when it accepts none of the fixture"

	| browser entities |
	browser := aBrowserClass openForTests: application.
	(self receptionlessTools includes: aBrowserClass name) ifTrue: [ ^ browser ].
	entities := self receivedEntitiesFor: browser.
	entities ifNil: [ ^ nil ].
	application miPropagate: entities.
	^ browser
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> preferredKinds [
	"For the tools whose #canFollowEntity: accepts more than they usefully display: the kind of entity (a selector of the entities) they receive first"

	^ { (#MiCoUsageMapBrowser -> #isMethod) } asDictionary
]

{ #category : 'running' }
MiArchitecturalRuntimeTest >> receivedEntitiesFor: aBrowser [
	"The first collection of the fixture that aBrowser accepts, nil when it accepts none"

	^ (self candidateEntitiesFor: aBrowser) detect: [ :each | aBrowser canFollowEntity: each ] ifNone: [ nil ]
]

{ #category : 'accessing' }
MiArchitecturalRuntimeTest >> receptionlessTools [
	"The names of the tools that do not receive entities from the bus: they show the Moose models installed in the root, where #setUp installs the fixture"

	^ #( #MiModelsBrowser )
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
	application browsers copy do: [ :each | each withWindowDo: [ :window | window close ] ].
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
	"Every concrete tool of the MooseIDE-* packages, as MiAbstractArchitecturalRule defines a browser"

	^ (MiAbstractBrowser allSubclasses select: [ :each | each isAbstract not and: [ each package name beginsWith: 'MooseIDE-' ] ])
		  sorted: [ :a :b | a name < b name ]
]
