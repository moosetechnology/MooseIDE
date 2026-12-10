"
I am the model of MiFilesBrowser.

Purpose: keep the Moose model explored by the files browser, and the file (or folder) selected in it.

Collaborators:
- browser: MiFilesBrowser, which sets the Moose model when it receives one, and the file reference when a file is selected.

Invariants:
- #entities answers the received Moose model (itself a collection of entities), whose files the browser displays;
- #miSelectedEntities answers #entities, always a collection (empty before any entity is received).

Main API: #mooseModel, #mooseModel:, #fileReference, #fileReference:, #entities, #miSelectedEntities.
"
Class {
	#name : 'MiFilesModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'fileReference',
		'mooseModel'
	],
	#category : 'MooseIDE-Famix-FilesBrowser',
	#package : 'MooseIDE-Famix',
	#tag : 'FilesBrowser'
}

{ #category : 'accessing' }
MiFilesModel >> entities: aMooseModel [
	"A Moose model is itself a collection of entities"

	super entities: aMooseModel.
	mooseModel := aMooseModel
]

{ #category : 'accessing' }
MiFilesModel >> fileReference [
	^ fileReference
]

{ #category : 'accessing' }
MiFilesModel >> fileReference: anObject [
	fileReference := anObject
]

{ #category : 'accessing' }
MiFilesModel >> miSelectedEntities [
	"Nothing is selected in the files browser: the actions work on all its entities (see #entitiesForActions)"

	^ #(  )
]

{ #category : 'accessing' }
MiFilesModel >> mooseModel [
	^ mooseModel
]

{ #category : 'accessing' }
MiFilesModel >> mooseModel: anObject [
	mooseModel := anObject
]
