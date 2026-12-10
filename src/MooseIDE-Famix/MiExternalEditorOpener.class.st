Class {
	#name : 'MiExternalEditorOpener',
	#superclass : 'OSPlatformVisitor',
	#instVars : [
		'command',
		'pathString'
	],
	#category : 'MooseIDE-Famix-SourceText',
	#package : 'MooseIDE-Famix',
	#tag : 'SourceText'
}

{ #category : 'as yet unclassified' }
MiExternalEditorOpener class >> open: aPathString using: editorCommand [
	self new
		pathString: aPathString;
		command: editorCommand;
		visit
]

{ #category : 'accessing' }
MiExternalEditorOpener >> command [

	^ command
]

{ #category : 'accessing' }
MiExternalEditorOpener >> command: anObject [

	command := anObject
]

{ #category : 'as yet unclassified' }
MiExternalEditorOpener >> open: aPathString using: editorCommand [
	self new
]

{ #category : 'accessing' }
MiExternalEditorOpener >> pathString [

	^ pathString
]

{ #category : 'accessing' }
MiExternalEditorOpener >> pathString: anObject [

	pathString := anObject
]

{ #category : 'private - ffi' }
MiExternalEditorOpener >> privShellExecute: lpOperation file: lpFile parameters: lpParameters directory: lpDirectory show: nShowCmd [
	^ self ffiCall: #(
			FFIConstantHandle ShellExecuteA(
     				int 0, "Operation is not associated with a window"
     				char* lpOperation,
         			char* lpFile,
     				char* lpParameters,
     				char* lpDirectory,
        			int nShowCmd)) module: #shell32
]

{ #category : 'private - ffi' }
MiExternalEditorOpener >> visitMacOS: aPlatform [
	LibC runCommand: ('{1} "{2}" &' format: {command . pathString})
]

{ #category : 'private - ffi' }
MiExternalEditorOpener >> visitUnix: aPlatform [
	LibC runCommand: ('{1} "{2}" &' format: {command . pathString})
]

{ #category : 'private - ffi' }
MiExternalEditorOpener >> visitWindows: aPlatform [

	self
		privShellExecute: 'open'
		file: ('"{1}"' format: { command })
		parameters: ('"{1}"' format: { pathString })
		directory: ''
		show: 5 "SW_SHOW : Activates the window and displays it in its current size and position."
]
