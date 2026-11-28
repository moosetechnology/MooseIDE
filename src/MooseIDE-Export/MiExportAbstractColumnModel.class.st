"
I am the abstract superclass of the columns of the entities exporter (MiExportBrowser).

Purpose: a column has a name (its header in the table and in the exported CSV file) and computes, for each entity, the value to show and export.

Collaborators:
- MiExportModel, which keeps the list of columns and uses them to fill the table and write the CSV file;
- my subclasses: MiExportPropertyColumnModel (a property of the metamodel) and MiExportQueryColumnModel (a block or symbol).

Invariants:
- I am abstract; subclasses implement #privatePrintValueFor:;
- #printValueFor: never fails: it answers 'error' when computing the value raises an exception.

Main API:
- #name, #name:;
- #printValueFor:, #exportValueFor:;
- #isPropertyColumn, #isQueryColumn.
"
Class {
	#name : 'MiExportAbstractColumnModel',
	#superclass : 'Object',
	#instVars : [
		'name'
	],
	#category : 'MooseIDE-Export-Browser',
	#package : 'MooseIDE-Export',
	#tag : 'Browser'
}

{ #category : 'testing' }
MiExportAbstractColumnModel class >> isAbstract [
	
	^self  == MiExportAbstractColumnModel
]

{ #category : 'api' }
MiExportAbstractColumnModel >> exportValueFor: anEntity [
	^ self printValueFor: anEntity
]

{ #category : 'testing' }
MiExportAbstractColumnModel >> isPropertyColumn [

	^ false
]

{ #category : 'testing' }
MiExportAbstractColumnModel >> isQueryColumn [

	^ false
]

{ #category : 'accessing' }
MiExportAbstractColumnModel >> name [

	^ name
]

{ #category : 'accessing' }
MiExportAbstractColumnModel >> name: anObject [

	name := anObject
]

{ #category : 'api' }
MiExportAbstractColumnModel >> printValueFor: anEntity [

	^ [ self privatePrintValueFor: anEntity ]
		  on: Exception
		  do: [ 'error' ]
]

{ #category : 'private' }
MiExportAbstractColumnModel >> privatePrintValueFor: anEntity [
	self subclassResponsibility
]
