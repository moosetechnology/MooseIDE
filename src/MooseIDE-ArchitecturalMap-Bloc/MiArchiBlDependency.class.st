"
I am a dependency of an architectural map shown with Bloc: from a source node to a target node (MiArchiBlNode), with the Famix associations behind it.

Collaborators: MiArchiBlTreeBuilder creates me, either for one association between two entities (#dependencies) or for all those between two visible nodes (#visibleDependencies); MiArchiBlVisualization draws me as a line.

Invariant: I always have at least one association.

API: #source, #target, #associations, #association (the first one)
"
Class {
	#name : 'MiArchiBlDependency',
	#superclass : 'Object',
	#instVars : [
		'source',
		'target',
		'associations'
	],
	#category : 'MooseIDE-ArchitecturalMap-Bloc-data',
	#package : 'MooseIDE-ArchitecturalMap-Bloc',
	#tag : 'data'
}

{ #category : 'accessing' }
MiArchiBlDependency >> association [
	"The first association behind me"

	^ associations first
]

{ #category : 'accessing' }
MiArchiBlDependency >> association: aFamixAssociation [

	associations := { aFamixAssociation }
]

{ #category : 'accessing' }
MiArchiBlDependency >> associations [

	^ associations
]

{ #category : 'accessing' }
MiArchiBlDependency >> associations: aCollection [

	associations := aCollection
]

{ #category : 'printing' }
MiArchiBlDependency >> printOn: aStream [

	aStream
		print: source;
		nextPutAll: ' -> ';
		print: target
]

{ #category : 'accessing' }
MiArchiBlDependency >> source [

	^ source
]

{ #category : 'accessing' }
MiArchiBlDependency >> source: aNode [

	source := aNode
]

{ #category : 'accessing' }
MiArchiBlDependency >> target [

	^ target
]

{ #category : 'accessing' }
MiArchiBlDependency >> target: aNode [

	target := aNode
]
