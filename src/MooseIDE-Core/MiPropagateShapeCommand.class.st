"
I propagate the element of a map I am run on on the buses of the browser (`#miPropagateOn:`), without the browser receiving it back (`#freezeDuring:`): a Roassal shape or a Moose entity. See `MiShapeCommand`.
"
Class {
	#name : 'MiPropagateShapeCommand',
	#superclass : 'MiShapeCommand',
	#category : 'MooseIDE-Core-Command',
	#package : 'MooseIDE-Core',
	#tag : 'Command'
}

{ #category : 'default' }
MiPropagateShapeCommand class >> defaultDescription [

	^ 'Propagate the entity on the browser buses'
]

{ #category : 'default' }
MiPropagateShapeCommand class >> defaultName [

	^ 'Propagate'
]

{ #category : 'executing' }
MiPropagateShapeCommand >> execute [

	browser freezeDuring: [ self context miPropagateOn: browser buses ]
]
