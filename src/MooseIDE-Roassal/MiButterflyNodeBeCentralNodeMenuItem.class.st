Class {
	#name : 'MiButterflyNodeBeCentralNodeMenuItem',
	#superclass : 'MiButterflyNodeMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'testing' }
MiButterflyNodeBeCentralNodeMenuItem >> canBeExecuted [
	"HMenuBuilder pre-filters items for group/separator purposes before #visualization: is
	 set (only set right before #buildOn: is sent, further down the same pipeline); answer
	 true when it isn't set yet so the item survives that pre-pass, since #buildOn: re-checks
	 #canBeExecuted itself once #visualization: is actually available and is authoritative
	 for whether the item is really shown."

	^ visualization isNil or: [
		  shape model rawModel ~= visualization centralNode rawModel ]
]

{ #category : 'execution' }
MiButterflyNodeBeCentralNodeMenuItem >> execute [

	visualization mapModel currentEntity: shape model rawModel.
	visualization mapModel browser visualization run
]

{ #category : 'accessing' }
MiButterflyNodeBeCentralNodeMenuItem >> group [ 

	^ 4
]

{ #category : 'accessing' }
MiButterflyNodeBeCentralNodeMenuItem >> label [

	^ 'Be central node'
]
