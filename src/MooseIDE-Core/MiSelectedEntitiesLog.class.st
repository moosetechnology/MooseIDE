"
I am one entry of the history of a bus (MiLogger): the entities propagated on it at one time.

Collaborators: MiLogger creates me (#newLogFor:) and keeps me, most recent first; MiBusLogBrowser shows me and its model (MiBusLogModel) answers my entities when I am selected; #activateIn: propagates my entities again on a bus (MiBus>>#refreshBrowsersWith:).

Main API: #entities, #activateIn:.
"
Class {
	#name : 'MiSelectedEntitiesLog',
	#superclass : 'Object',
	#instVars : [
		'entities'
	],
	#category : 'MooseIDE-Core-Logger',
	#package : 'MooseIDE-Core',
	#tag : 'Logger'
}

{ #category : 'instance creation' }
MiSelectedEntitiesLog class >> entities: selectedEntities [
	^ self new entities: selectedEntities
]

{ #category : 'activation' }
MiSelectedEntitiesLog >> activateIn: aBus [

	aBus refreshBrowsersWith: self entities
]

{ #category : 'accessing' }
MiSelectedEntitiesLog >> entities [
	^ entities
]

{ #category : 'accessing' }
MiSelectedEntitiesLog >> entities: anObject [
	entities := anObject
]

{ #category : 'printing' }
MiSelectedEntitiesLog >> printOn: aStream [
	aStream
		nextPutAll: 'log(';
		nextPutAll: entities class name;
		nextPutAll: ')'
]
