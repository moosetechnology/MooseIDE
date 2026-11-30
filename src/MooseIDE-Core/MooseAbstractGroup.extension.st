Extension { #name : 'MooseAbstractGroup' }

{ #category : '*MooseIDE-Core' }
MooseAbstractGroup >> miPropagate [
	"Propagates me on the default bus. I am already a collection of entities"

	MiApplication current miPropagate: self
]

{ #category : '*MooseIDE-Core' }
MooseAbstractGroup >> miPropagateOn: buses [
	"Propagates me on buses. I am already a collection of entities"

	MiApplication current miPropagate: self on: buses
]
