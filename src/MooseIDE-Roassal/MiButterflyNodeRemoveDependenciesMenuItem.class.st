Class {
	#name : 'MiButterflyNodeRemoveDependenciesMenuItem',
	#superclass : 'MiButterflyNodeMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyNodeRemoveDependenciesMenuItem >> execute [

	visualization removeNodesFor: shape
]

{ #category : 'accessing' }
MiButterflyNodeRemoveDependenciesMenuItem >> group [

	^ 3
]

{ #category : 'accessing' }
MiButterflyNodeRemoveDependenciesMenuItem >> label [

	^ 'Remove dependencies'
]
