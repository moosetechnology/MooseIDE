"
I am a dependency of an architectural map shown with Bloc: from a source node to a target node (MiArchitecturalMapNodeBl), with the Famix associations behind it.

Collaborators: MiArchitecturalMapTreeBl creates me, either for one association between two entities (#dependencies) or for all those between two visible nodes (#visibleDependencies); MiArchitecturalMapViewBl draws me as a line.

Invariant: I always have at least one association.

API: #source, #target, #associations, #association (the first one)
"
Class {
	#name : 'MiArchitecturalMapDependencyBl',
	#superclass : 'Object',
	#instVars : [
		'source',
		'target',
		'associations'
	],
	#category : 'MooseIDE-ArchitecturalMap-Bloc',
	#package : 'MooseIDE-ArchitecturalMap-Bloc'
}

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> association [
	"The first association behind me"

	^ associations first
]

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> association: aFamixAssociation [

	associations := { aFamixAssociation }
]

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> associations [

	^ associations
]

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> associations: aCollection [

	associations := aCollection
]

{ #category : 'printing' }
MiArchitecturalMapDependencyBl >> printOn: aStream [

	aStream
		print: source;
		nextPutAll: ' -> ';
		print: target
]

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> source [

	^ source
]

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> source: aNode [

	source := aNode
]

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> target [

	^ target
]

{ #category : 'accessing' }
MiArchitecturalMapDependencyBl >> target: aNode [

	target := aNode
]
