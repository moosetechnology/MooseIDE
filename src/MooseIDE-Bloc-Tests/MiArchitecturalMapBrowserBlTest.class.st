"
The tests of the architectural map browser, run on its Bloc front-end (MiArchitecturalMapBrowserBl).
"
Class {
	#name : 'MiArchitecturalMapBrowserBlTest',
	#superclass : 'MiAbstractArchitecturalMapBrowserTest',
	#category : 'MooseIDE-Bloc-Tests-ArchitecturalMap',
	#package : 'MooseIDE-Bloc-Tests',
	#tag : 'ArchitecturalMap'
}

{ #category : 'running' }
MiArchitecturalMapBrowserBlTest >> browserClass [

	^ MiArchitecturalMapBrowserBl
]

{ #category : 'tests' }
MiArchitecturalMapBrowserBlTest >> testAvailableLayoutsAreTheBlocOnes [

	self assert: browser specModel availableLayouts equals: MiBlAbstractLayout availableLayouts.
	browser specModel availableLayouts do: [ :each | self assert: each layoutName isString ]
]

{ #category : 'tests' }
MiArchitecturalMapBrowserBlTest >> testMiSelectedEntitiesWithSelection [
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
MiArchitecturalMapBrowserBlTest >> testShowLoadingMessage [

	self skip: 'No loading message in the Bloc map yet'
]
