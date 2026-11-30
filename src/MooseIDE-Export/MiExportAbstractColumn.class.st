"
I am the abstract superclass of the columns of the entities exporter (MiExportBrowser).

Purpose: a column has a name (its header in the table and in the exported CSV file) and computes, for each entity, the value to show and export.

Collaborators:
- MiExportModel, which keeps the list of columns and uses them to fill the table and write the CSV file;
- my subclasses: MiExportPropertyColumn (a property of the metamodel) and MiExportQueryColumn (a block or symbol).

Invariants:
- I am abstract; subclasses implement #privatePrintValueFor:;
- #printValueFor: never fails: it answers 'error' when computing the value raises an exception.

Main API:
- #name, #name:;
- #printValueFor:, #exportValueFor:;
- #isPropertyColumn, #isQueryColumn.
"
Class {
	#name : 'MiExportAbstractColumn',
	#superclass : 'Object',
	#instVars : [
		'name'
	],
	#category : 'MooseIDE-Export-Browser',
	#package : 'MooseIDE-Export',
	#tag : 'Browser'
}

{ #category : 'testing' }
MiExportAbstractColumn class >> isAbstract [

	^ self == MiExportAbstractColumn
]

{ #category : 'api' }
MiExportAbstractColumn >> exportValueFor: anEntity [
	^ self printValueFor: anEntity
]

{ #category : 'testing' }
MiExportAbstractColumn >> isPropertyColumn [

	^ false
]

{ #category : 'testing' }
MiExportAbstractColumn >> isQueryColumn [

	^ false
]

{ #category : 'accessing' }
MiExportAbstractColumn >> name [

	^ name
]

{ #category : 'accessing' }
MiExportAbstractColumn >> name: anObject [

	name := anObject
]

{ #category : 'api' }
MiExportAbstractColumn >> printValueFor: anEntity [

	^ [ self privatePrintValueFor: anEntity ]
		  on: Exception
		  do: [ 'error' ]
]

{ #category : 'private' }
MiExportAbstractColumn >> privatePrintValueFor: anEntity [
	self subclassResponsibility
]
