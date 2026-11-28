"
I am a column of the entities exporter (MiExportBrowser) whose value is computed by a query: a one-argument block or a symbol, evaluated on each entity.

Purpose: allow default columns (Name, Type) and custom columns written by the user.

Collaborators:
- MiExportModel, which creates the default columns and the custom ones (#addColumnForQuery:withName:, removed with #removeColumnForQueryNamed:).

Invariants: the query understands #value: with an entity as argument.

Main API: #query, #query:, #name:, #printValueFor: (inherited).
"
Class {
	#name : 'MiExportQueryColumnModel',
	#superclass : 'MiExportAbstractColumnModel',
	#instVars : [
		'query'
	],
	#category : 'MooseIDE-Export-Browser',
	#package : 'MooseIDE-Export',
	#tag : 'Browser'
}

{ #category : 'testing' }
MiExportQueryColumnModel >> isQueryColumn [

	^ true
]

{ #category : 'accessing' }
MiExportQueryColumnModel >> privatePrintValueFor: anEntity [
	^ query value: anEntity
]

{ #category : 'accessing' }
MiExportQueryColumnModel >> query [

	^ query
]

{ #category : 'accessing' }
MiExportQueryColumnModel >> query: anObject [

	query := anObject
]
