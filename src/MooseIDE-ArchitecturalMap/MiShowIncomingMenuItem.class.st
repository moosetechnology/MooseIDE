Class {
	#name : 'MiShowIncomingMenuItem',
	#superclass : 'MiArchitecturalNodeMenuItem',
	#category : 'MooseIDE-ArchitecturalMap-Browser',
	#package : 'MooseIDE-ArchitecturalMap',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiShowIncomingMenuItem >> canBeExecuted [

	^ shape isShape and: [ 
		  shape isNode and: [ 
			  shape model rawModel isTag or: [ 
				  shape model parent rawModel isTag ] ] ]
]

{ #category : 'accessing' }
MiShowIncomingMenuItem >> execute [

	visualization addIncomingsFor: shape model
]

{ #category : 'accessing' }
MiShowIncomingMenuItem >> label [
	^ 'Show incoming'
]
