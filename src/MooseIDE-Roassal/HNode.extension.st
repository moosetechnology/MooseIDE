Extension { #name : 'HNode' }

{ #category : '*MooseIDE-Roassal' }
HNode >> remove [

	self removeAllLinks.
	parent ifNotNil: [ parent remove: self ]
	
]

{ #category : '*MooseIDE-Roassal' }
HNode >> remove: anHNode [

	children remove: anHNode
	
]

{ #category : '*MooseIDE-Roassal' }
HNode >> removeAllLinks [

	self allDependencies do: [ :link | 
		link to removeLink: link.
		link from removeLink: link ]
]
