Class {
	#name : 'HBoxNodeStyle',
	#superclass : 'HBorderAndTitleStyle',
	#category : 'MooseIDE-LayerVisualization-Visualization',
	#package : 'MooseIDE-LayerVisualization',
	#tag : 'Visualization'
}

{ #category : 'building' }
HBoxNodeStyle >> layoutOn: aGroupOfShapes parent: anHNode [
	aGroupOfShapes ifEmpty: [ ^ self ].
	
	self relayout: aGroupOfShapes parent: anHNode.
	
	
]
