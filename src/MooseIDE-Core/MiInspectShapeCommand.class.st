"
I inspect the element of a map I am run on (`#miInspect`): a Roassal shape or a Moose entity. See `MiShapeCommand`.
"
Class {
	#name : 'MiInspectShapeCommand',
	#superclass : 'MiShapeCommand',
	#category : 'MooseIDE-Core-Command',
	#package : 'MooseIDE-Core',
	#tag : 'Command'
}

{ #category : 'default' }
MiInspectShapeCommand class >> defaultDescription [

	^ 'Inspect the entity in Moose'
]

{ #category : 'default' }
MiInspectShapeCommand class >> defaultName [

	^ 'Inspect'
]

{ #category : 'executing' }
MiInspectShapeCommand >> execute [

	self context miInspect
]
