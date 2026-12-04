Class {
	#name : 'MiSystemComplexityMenuItemStrategy',
	#superclass : 'HDefaultMenuItemStrategy',
	#category : 'MooseIDE-Roassal-SystemComplexity',
	#package : 'MooseIDE-Roassal',
	#tag : 'SystemComplexity'
}

{ #category : 'public' }
MiSystemComplexityMenuItemStrategy >> menuItemClassesFor: aShape [

	| clazz |
	clazz := self classFor: aShape.
	^ clazz subclasses , { HMiInspectMenuItem }
]
