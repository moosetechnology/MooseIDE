Class {
	#name : 'MiExportBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiExportBrowserTest >> browserClass [

	^ MiExportBrowser
]

{ #category : 'tests' }
MiExportBrowserTest >> testMiSelectedEntities [

	| entityToSelect |
	self assert: browser miSelectedEntities isEmpty.

	entityToSelect := FamixRepTestClass named: 'TestClass'.
	browser followEntities: { entityToSelect }.

	self assert: browser miSelectedEntities size equals: 1.
	self assert: browser miSelectedEntities anyOne equals: entityToSelect
]

{ #category : 'tests - receiving' }
MiExportBrowserTest >> testPropagateToOtherBrowser [
	"overriding because here we have 2 MiExportBrowser"

	self receiveEntityToSelect.

	browser canPropagate ifFalse: [ self skip ].

	browser propagateToOtherBrowser: MiExportBrowser.

	otherBrowser := browser application browsers
		                detect: [ :br |
		                br class = MiExportBrowser and: [ br ~= browser ] ]
		                ifNone: [ nil ].

	self assert: otherBrowser isNotNil.
	self
		assertCollection: otherBrowser miSelectedEntities
		hasSameElements: browser miSelectedItemToPropagate
]

{ #category : 'tests - tags' }
MiExportBrowserTest >> testSelectedTagSetAndGet [
	| model entity tag |
	model := FamixRepTestModel new.
	tag := model tagNamed: 'aTag'.
	entity := FamixRepTestClass new name: 'aClass' ; mooseModel: model ; yourself.

	browser followEntities: { entity }.
	browser selectedTag: tag.
	self assert: browser selectedTag equals: tag
]
