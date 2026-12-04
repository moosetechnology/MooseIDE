"
I test `MiBlocFrontEnd`: it offers the Bloc maps with the common ones, one per name, under the names of the Roassal maps, and no browser of another front-end.

## Collaborators & Context
- `MiFrontEnd`: the common browsers (`MiFrontEndTest`).
- The tests of the Bloc maps check that a Bloc map opens instead of its Roassal version.
- `MiAbstractApplicationTest`: each test runs with a `MiTestApplication` as `MiApplication current`.

## Assumptions & Invariants
- A test that changes the front-end changes it on the test application only, never on the user's application.

## Main API
- The tests only.
"
Class {
	#name : 'MiBlocFrontEndTest',
	#superclass : 'MiAbstractApplicationTest',
	#category : 'MooseIDE-Bloc-Tests',
	#package : 'MooseIDE-Bloc',
	#tag : 'Tests'
}

{ #category : 'tests' }
MiBlocFrontEndTest >> testBrowserNamed [
	"Each browser of mine is found under its name, and opens as itself"

	| frontEnd |
	frontEnd := MiBlocFrontEnd new.
	frontEnd specificBrowserClasses do: [ :each |
			self assert: (frontEnd browserNamed: each browserName) identicalTo: each.
			self assert: (frontEnd browserClassFor: each) identicalTo: each ]
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testOffersItsBrowsersAndTheCommonOnes [
	"And no browser of another front-end"

	| browsers mine |
	browsers := MiBlocFrontEnd new browserClasses.
	mine := MiBlocFrontEnd new specificBrowserClasses.
	self assert: (browsers includesAll: mine).
	self assert: (browsers includesAll: MiFrontEnd new browserClasses).
	self deny:
		(browsers anySatisfy: [ :each | (MiFrontEnd allSpecificBrowserClasses includes: each) and: [ (mine includes: each) not ] ])
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testOffersOnlyBlocBrowsers [

	self assert: (MiBlocFrontEnd new specificBrowserClasses allSatisfy: [ :each | each inheritsFrom: MiBlMapBrowser ])
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testOneBrowserPerName [

	| names |
	names := MiBlocFrontEnd new browserNames.
	self assert: names asSet size equals: names size
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testUseBlocFrontEnd [
	"MiApplication class>>#useBlocFrontEnd makes me the front-end of the current application"

	| app previous |
	app := MiApplication current.
	previous := app frontEnd.
	[
		MiApplication blocFrontEnd.
		self assert: app frontEnd class identicalTo: MiBlocFrontEnd ]
	ensure: [ app frontEnd: previous ]
]
