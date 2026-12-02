"
The tests of the architectural map browser, run on its Bloc front-end (MiArchitecturalMapBrowserBl), plus the choice of the front-end in the application (MiArchitecturalMapBrowser class>>frontEndClass).
"
Class {
	#name : 'MiArchitecturalMapBrowserBlTest',
	#superclass : 'MiArchitecturalMapBrowserTest',
	#category : 'MooseIDE-ArchitecturalMap-Bloc-Tests',
	#package : 'MooseIDE-ArchitecturalMap-Bloc-Tests'
}

{ #category : 'running' }
MiArchitecturalMapBrowserBlTest >> browserClass [

	^ MiArchitecturalMapBrowserBl
]

{ #category : 'tests' }
MiArchitecturalMapBrowserBlTest >> testAvailableLayoutsAreTheBlocOnes [

	self assert: browser specModel availableLayouts equals: MiArchitecturalMapLayoutBl availableLayouts.
	self assert: (browser specModel availableLayouts allSatisfy: [ :each | each layoutName isString ])
]

{ #category : 'tests' }
MiArchitecturalMapBrowserBlTest >> testFrontEndClassChosenInApplication [

	| app previous |
	app := MiArchitecturalMapBrowser currentApplication.
	previous := app architecturalMapBrowserClass.
	[
		app architecturalMapBrowserClass: MiArchitecturalMapBrowserBl.
		self assert: MiArchitecturalMapBrowser frontEndClass identicalTo: MiArchitecturalMapBrowserBl ] ensure: [
		app architecturalMapBrowserClass: previous ]
]

{ #category : 'tests' }
MiArchitecturalMapBrowserBlTest >> testFrontEndClassDefault [

	| app previous |
	app := MiArchitecturalMapBrowser currentApplication.
	previous := app architecturalMapBrowserClass.
	[
		app architecturalMapBrowserClass: nil.
		self assert: MiArchitecturalMapBrowser frontEndClass identicalTo: MiArchitecturalMapBrowser ] ensure: [
		app architecturalMapBrowserClass: previous ]
]

{ #category : 'tests' }
MiArchitecturalMapBrowserBlTest >> testMiSelectedItemWithSelection [

	self skip: 'No selection in the Bloc map yet'
]

{ #category : 'tests' }
MiArchitecturalMapBrowserBlTest >> testShowLoadingMessage [

	self skip: 'No loading message in the Bloc map yet'
]
