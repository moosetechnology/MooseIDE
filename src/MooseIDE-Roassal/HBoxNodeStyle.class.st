Class {
	#name : 'HBoxNodeStyle',
	#superclass : 'HBorderAndTitleStyle',
	#category : 'MooseIDE-Roassal-LayerVisualization',
	#package : 'MooseIDE-Roassal',
	#tag : 'LayerVisualization'
}

{ #category : 'building' }
HBoxNodeStyle >> layoutOn: aGroupOfShapes parent: anHNode [
	aGroupOfShapes ifEmpty: [ ^ self ].
	
	self relayout: aGroupOfShapes parent: anHNode.
	
	
]
