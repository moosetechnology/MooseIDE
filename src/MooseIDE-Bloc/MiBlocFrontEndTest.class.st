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
			self assert: (frontEnd browserNamed: each browserName) equals: each.
			self assert: (frontEnd browserClassFor: each) equals: each ]
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testOffersItsBrowsersAndTheCommonOnes [
	"And no browser of another front-end"

	self
		assertCollection: MiBlocFrontEnd new browserClasses
		hasSameElements: MiBlocFrontEnd new specificBrowserClasses , MiFrontEnd new browserClasses
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testOffersOnlyBlocBrowsers [

	MiBlocFrontEnd new specificBrowserClasses do: [ :each | self assert: (each inheritsFrom: MiBlMapBrowser) ]
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testOneBrowserPerName [

	| names |
	names := MiBlocFrontEnd new browserNames.
	self assert: names asSet size equals: names size
]

{ #category : 'tests' }
MiBlocFrontEndTest >> testUseBlocFrontEnd [
	"MiApplication class>>#blocFrontEnd makes me the front-end of the current application"

	application class blocFrontEnd.
	self assert: application frontEnd class equals: MiBlocFrontEnd
]
