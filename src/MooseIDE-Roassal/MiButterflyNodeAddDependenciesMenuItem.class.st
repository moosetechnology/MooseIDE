Class {
	#name : 'MiButterflyNodeAddDependenciesMenuItem',
	#superclass : 'MiButterflyNodeMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyNodeAddDependenciesMenuItem >> execute [

	visualization addNodesFor: shape
]

{ #category : 'accessing' }
MiButterflyNodeAddDependenciesMenuItem >> group [

	^ 3
]

{ #category : 'accessing' }
MiButterflyNodeAddDependenciesMenuItem >> label [

	^ 'Add dependencies'
]
