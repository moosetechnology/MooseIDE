Class {
	#name : 'MiButterflyNodeRemoveDependencies',
	#superclass : 'MiButterflyNodeMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyNodeRemoveDependencies >> execute [

	visualization removeNodesFor: shape
]

{ #category : 'accessing' }
MiButterflyNodeRemoveDependencies >> group [

	^ 3
]

{ #category : 'accessing' }
MiButterflyNodeRemoveDependencies >> label [

	^ 'Remove dependencies'
]
