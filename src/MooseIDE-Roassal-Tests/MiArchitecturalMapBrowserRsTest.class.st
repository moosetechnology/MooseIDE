Class {
	#name : 'MiArchitecturalMapBrowserRsTest',
	#superclass : 'MiAbstractArchitecturalMapBrowserTest',
	#category : 'MooseIDE-Roassal-Tests-ArchitecturalMap',
	#package : 'MooseIDE-Roassal-Tests',
	#tag : 'ArchitecturalMap'
}

{ #category : 'running' }
MiArchitecturalMapBrowserRsTest >> browserClass [

	^ MiArchitecturalMapBrowser
]

{ #category : 'tests' }
MiArchitecturalMapBrowserRsTest >> testMiSelectedEntitiesWithSelection [
	"returns selected entities"
	| map |
	map := browser visualization.
	
	browser followEntities: { entity1 . entity2 . entity3 }.
	map canvas setSelectedShapes: (RSGroup with: (map shapeFromEntity: entity1) with:  (map shapeFromEntity: entity3) ).
	
	self assertCollection: browser miSelectedEntities hasSameElements:   { entity1 . entity3 }.
	
]

{ #category : 'tests' }
MiArchitecturalMapBrowserRsTest >> testShowLoadingMessage [

	| labels |
	browser visualization showLoadingMessage.
	labels := browser canvas shapes select: [ :shape | shape isKindOf: RSLabel ].
	self assert: labels size equals: 1.
	self assert: labels first text equals: 'Building visualization...'
]
