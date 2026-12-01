Class {
	#name : 'MiFilesBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiFilesBrowserTest >> browserClass [
	^ MiFilesBrowser
]

{ #category : 'running' }
MiFilesBrowserTest >> defaultEntityToSelect [

	^ MooseModel new
		  rootFolder: FileSystem workingDirectory;
		  add: MooseEntity new;
		  yourself
]

{ #category : 'tests' }
MiFilesBrowserTest >> testCanTagEntities [
	self deny: browser canTagEntities 
]

{ #category : 'tests' }
MiFilesBrowserTest >> testMiSelectedItem [
	"Nothing is selected in the files browser: the actions work on all its entities"

	self receiveEntityToSelect.
	self assertEmpty: browser miSelectedItem.
	self assert: browser specModel entitiesForActions equals: entityToSelect
]
