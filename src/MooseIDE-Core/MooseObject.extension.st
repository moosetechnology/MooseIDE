Extension { #name : 'MooseObject' }

{ #category : '*MooseIDE-Core' }
MooseObject >> iconNamed: aSymbol [

	^ MiApplication current iconProvider iconNamed: aSymbol
]

{ #category : '*MooseIDE-Core' }
MooseObject >> miDescription [

	^ self description
]

{ #category : '*MooseIDE-Core' }
MooseObject >> miInspect [

	MiInspectorBrowser inspect: self
]

{ #category : '*MooseIDE-Core' }
MooseObject >> miPropagate [
	"Propagates me on the default bus, as a collection of entities"

	MiApplication current miPropagate: { self }
]

{ #category : '*MooseIDE-Core' }
MooseObject >> miPropagateOn: buses [
	"Propagates me on buses, as a collection of entities"

	MiApplication current miPropagate: { self } on: buses
]
