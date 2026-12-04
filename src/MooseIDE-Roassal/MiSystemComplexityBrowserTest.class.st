Class {
	#name : 'MiSystemComplexityBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Roassal-SystemComplexity',
	#package : 'MooseIDE-Roassal',
	#tag : 'SystemComplexity'
}

{ #category : 'running' }
MiSystemComplexityBrowserTest >> browserClass [

	^ MiSystemComplexityBrowser
]

{ #category : 'running' }
MiSystemComplexityBrowserTest >> defaultEntityToSelect [

	^ super defaultEntityToSelect asMooseGroup
]

{ #category : 'tests' }
MiSystemComplexityBrowserTest >> testCanTagEntities [
	self deny: browser canTagEntities 
]

{ #category : 'tests' }
MiSystemComplexityBrowserTest >> testSettingsAction [

	self assert: browser hasSettings
]
