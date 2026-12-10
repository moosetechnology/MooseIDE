Class {
	#name : 'MiDistributionMapBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Roassal-Tests-DistributionMap',
	#package : 'MooseIDE-Roassal-Tests',
	#tag : 'DistributionMap'
}

{ #category : 'running' }
MiDistributionMapBrowserTest >> browserClass [

	^ MiDistributionMapBrowser
]

{ #category : 'running' }
MiDistributionMapBrowserTest >> receiveEntityToSelect [

	browser receiveEntities: entityToSelect asMooseGroup
]

{ #category : 'tests - tags' }
MiDistributionMapBrowserTest >> testSelectedTagSetAndGet [
	| model entity tag |
	model := FamixRepTestModel new.
	tag := model tagNamed: 'aTag'.
	entity := FamixRepTestClass new name: 'aClass' ; mooseModel: model ; yourself.

	browser followEntities: { entity }.
	browser selectedTag: tag.
	self assert: browser selectedTag equals: tag
]

{ #category : 'tests' }
MiDistributionMapBrowserTest >> testSettingsAction [

	self assert: browser hasSettings
]
