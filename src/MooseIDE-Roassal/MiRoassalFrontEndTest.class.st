"
I test `MiRoassalFrontEnd`: it is the default front-end, offers the visualization browsers with the common ones, one per name.

## Collaborators & Context
- `MiFrontEnd`: the common browsers (`MiFrontEndTest`).
- `MiAbstractApplicationTest`: each test runs with a `MiTestApplication` as `MiApplication current`.

## Assumptions & Invariants
- A test that changes the front-end changes it on the test application only, never on the user's application.

## Main API
- The tests only.
"
Class {
	#name : 'MiRoassalFrontEndTest',
	#superclass : 'MiAbstractApplicationTest',
	#category : 'MooseIDE-Roassal-Tests',
	#package : 'MooseIDE-Roassal',
	#tag : 'Tests'
}

{ #category : 'tests' }
MiRoassalFrontEndTest >> testBrowserNamed [
	"Each browser of mine is found under its name, and opens as itself"

	| frontEnd |
	frontEnd := MiRoassalFrontEnd new.
	frontEnd specificBrowserClasses do: [ :each |
			self assert: (frontEnd browserNamed: each browserName) identicalTo: each.
			self assert: (frontEnd browserClassFor: each) identicalTo: each ]
]

{ #category : 'tests' }
MiRoassalFrontEndTest >> testIsTheDefault [

	self assert: MiFrontEnd default class identicalTo: MiRoassalFrontEnd
]

{ #category : 'tests' }
MiRoassalFrontEndTest >> testOffersItsBrowsersAndTheCommonOnes [

	| browsers |
	browsers := MiRoassalFrontEnd new browserClasses.
	self assert: (browsers includesAll: MiRoassalFrontEnd new specificBrowserClasses).
	self assert: (browsers includesAll: MiFrontEnd new browserClasses).
	self assert: browsers size equals: MiRoassalFrontEnd new specificBrowserClasses size + MiFrontEnd new browserClasses size
]

{ #category : 'tests' }
MiRoassalFrontEndTest >> testOffersTheVisualizationBrowsers [

	self
		assertCollection: MiRoassalFrontEnd new specificBrowserClasses
		includesAll: (MiAbstractVisualizationBrowser allSubclasses reject: [ :each | each isAbstract ])
]

{ #category : 'tests' }
MiRoassalFrontEndTest >> testOneBrowserPerName [

	| names |
	names := MiRoassalFrontEnd new browserNames.
	self assert: names asSet size equals: names size
]

{ #category : 'tests' }
MiRoassalFrontEndTest >> testUseRoassalFrontEnd [
	"MiApplication class>>#useRoassalFrontEnd makes me the front-end of the current application"

	| app previous |
	app := MiApplication current.
	previous := app frontEnd.
	[
		MiApplication blocFrontEnd.
		MiApplication roassalFrontEnd.
		self assert: app frontEnd class identicalTo: MiRoassalFrontEnd ]
	ensure: [ app frontEnd: previous ]
]
