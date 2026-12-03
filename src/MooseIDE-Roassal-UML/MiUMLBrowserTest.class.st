Class {
	#name : 'MiUMLBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Roassal-UML-Tests',
	#package : 'MooseIDE-Roassal-UML',
	#tag : 'Tests'
}

{ #category : 'running' }
MiUMLBrowserTest >> browserClass [
	^ MiUMLBrowser
]

{ #category : 'running' }
MiUMLBrowserTest >> browserVisualization [

	^browser instVarNamed: #mainPresenter
]

{ #category : 'tests' }
MiUMLBrowserTest >> testCanTagEntities [
	self deny: browser canTagEntities 
]

{ #category : 'tests' }
MiUMLBrowserTest >> testMiSelectedItem [
	"Without selection, miSelectedItem is empty and the actions work on all the entities"

	self assert: browser miSelectedItem isEmpty.

	entityToSelect := FamixStClass named: 'TestClass'.
	browser followEntities: { entityToSelect }.

	self assert: browser miSelectedItem isEmpty.
	self assert: browser specModel entitiesForActions size equals: 1.
	self assert: browser specModel entitiesForActions anyOne equals: entityToSelect
]

{ #category : 'tests' }
MiUMLBrowserTest >> testMiSelectedItemWithSelection [
	"returns selected entities"
	| map entity1 entity2 entity3 |
	entity1 := FamixStClass new name: 'class1' ; yourself.
	entity2 := FamixStClass new name: 'class2' ; yourself.
	entity3 := FamixStClass new name: 'class3' ; yourself.

	map := self browserVisualization.
	
	browser followEntities: { entity1 . entity2 . entity3 }.
	map canvas setSelectedShapes: (RSGroup with: (map shapeFromEntity: entity1) with: (map shapeFromEntity: entity3)).
	
	self assertCollection: browser miSelectedItem hasSameElements:   { entity1 . entity3 }.
]

{ #category : 'tests' }
MiUMLBrowserTest >> testSettingsAction [

	self assert: browser hasSettings
]
