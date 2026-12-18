"
The tests of the architectural map browser, run on its Bloc front-end (MiBlArchitecturalMapBrowser).
"
Class {
	#name : 'MiBlArchitecturalMapBrowserTest',
	#superclass : 'MiAbstractArchitecturalMapBrowserTest',
	#category : 'MooseIDE-Bloc-Tests-ArchitecturalMap',
	#package : 'MooseIDE-Bloc-Tests',
	#tag : 'ArchitecturalMap'
}

{ #category : 'running' }
MiBlArchitecturalMapBrowserTest >> browserClass [

	^ MiBlArchitecturalMapBrowser
]

{ #category : 'tests' }
MiBlArchitecturalMapBrowserTest >> testAvailableLayoutsAreTheBlocOnes [

	self assert: browser specModel availableMapLayouts equals: MiBlAbstractLayout availableLayouts.
	browser specModel availableMapLayouts do: [ :each | self assert: each layoutName isString ]
]

{ #category : 'tests' }
MiBlArchitecturalMapBrowserTest >> testMiSelectedEntitiesWithSelection [
	"returns selected entities: entity1 and entity3 selected in the map (through its visualization, in the UI process of its space)"

	browser followEntities: {
			entity1.
			entity2.
			entity3 }.
	browser space deferAndSettle: [
			| view |
			view := browser view.
			view selectNodes: ((view boxes collect: [ :each | view nodeOf: each ]) select: [ :each |
						 {
							 entity1.
							 entity3 } includes: each entity ]) ].
	self assertCollection: browser miSelectedEntities hasSameElements: {
			entity1.
			entity3 }
]

{ #category : 'tests' }
MiBlArchitecturalMapBrowserTest >> testShowLoadingMessage [

	self skip: 'No loading message in the Bloc map yet'
]
