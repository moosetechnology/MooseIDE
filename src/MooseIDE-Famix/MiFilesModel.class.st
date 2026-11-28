"
I am the model of MiFilesBrowser.

Purpose: keep the Moose model explored by the files browser, and the file (or folder) selected in it.

Collaborators:
- browser: MiFilesBrowser, which sets the Moose model when it receives one, and the file reference when a file is selected.

Invariants:
- #entities answers an empty collection: the browser displays files, not entities;
- #miSelectedItem is not implemented yet (it is still the subclassResponsibility of MiAbstractModel); the browser propagates the Moose model.

Main API: #mooseModel, #mooseModel:, #fileReference, #fileReference:, #entities.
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
MiFilesModel >> entities [
	^#()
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
MiFilesModel >> mooseModel [
	^ mooseModel
]

{ #category : 'accessing' }
MiFilesModel >> mooseModel: anObject [
	mooseModel := anObject
]
