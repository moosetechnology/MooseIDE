"
I am a moose entity bus to which registered browsers can ""write"" and ""read"" entities
"
Class {
	#name : 'MiBus',
	#superclass : 'Object',
	#instVars : [
		'name',
		'browsers',
		'logger'
	],
	#category : 'MooseIDE-Core-Application',
	#package : 'MooseIDE-Core',
	#tag : 'Application'
}

{ #category : 'instance creation' }
MiBus class >> named: aName [
	^ self new
		name: aName;
		yourself
]

{ #category : 'accessing' }
MiBus >> browsers [
	^ browsers
]

{ #category : 'private' }
MiBus >> globallySelect: anEntity [

	(self logger newLogFor: anEntity) activateIn: self
]

{ #category : 'initialization' }
MiBus >> initialize [
	super initialize.
	browsers := Set new.
	logger := MiLogger new
]

{ #category : 'accessing' }
MiBus >> logger [
	^ logger
]

{ #category : 'accessing' }
MiBus >> name [
	^ name
]

{ #category : 'accessing' }
MiBus >> name: anObject [
	name := anObject
]

{ #category : 'printing' }
MiBus >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPutAll: ':''' ;
		nextPutAll: name ;
		nextPut: $'
]

{ #category : 'actions' }
MiBus >> refreshBrowsersWith: anEntity [
	self browsers do: [ :browser | browser receiveEntities: anEntity ]
]

{ #category : 'actions' }
MiBus >> registerBrowser: aBrowser [
	browsers add: aBrowser
]

{ #category : 'actions' }
MiBus >> unregisterBrowser: aBrowser [
	browsers remove: aBrowser
]
