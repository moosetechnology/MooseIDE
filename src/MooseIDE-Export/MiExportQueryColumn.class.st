"
I am a column of the entities exporter (MiExportBrowser) whose value is computed by a query: a one-argument block or a symbol, evaluated on each entity.

Purpose: allow default columns (Name, Type) and custom columns written by the user.

Collaborators:
- MiExportModel, which creates the default columns and the custom ones (#addColumnForQuery:withName:, removed with #removeColumnForQueryNamed:).

Invariants: the query understands #value: with an entity as argument.

Main API: #query, #query:, #name:, #printValueFor: (inherited).
"
Class {
	#name : 'MiExportQueryColumn',
	#superclass : 'MiExportAbstractColumn',
	#instVars : [
		'query'
	],
	#category : 'MooseIDE-Export-Browser',
	#package : 'MooseIDE-Export',
	#tag : 'Browser'
}

{ #category : 'testing' }
MiExportQueryColumn >> isQueryColumn [

	^ true
]

{ #category : 'accessing' }
MiExportQueryColumn >> privatePrintValueFor: anEntity [
	^ query value: anEntity
]

{ #category : 'accessing' }
MiExportQueryColumn >> query [

	^ query
]

{ #category : 'accessing' }
MiExportQueryColumn >> query: anObject [

	query := anObject
]
