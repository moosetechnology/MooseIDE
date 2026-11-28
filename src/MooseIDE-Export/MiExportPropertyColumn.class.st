"
I am a column of the entities exporter (MiExportBrowser) showing a property of the entities, as described in their metamodel (an FM3Property).

Purpose: answer the value of the property for each entity.

Collaborators:
- MiExportModel, which creates one of me for each property common to the exported entities (#addColumnForProperty:);
- the FM3Property I show.

Invariants: my name is the name of the property.

Main API:
- class side: #forProperty:;
- #property, #property:, #printValueFor: (inherited).
"
Class {
	#name : 'MiExportPropertyColumn',
	#superclass : 'MiExportAbstractColumn',
	#instVars : [
		'property'
	],
	#category : 'MooseIDE-Export-Browser',
	#package : 'MooseIDE-Export',
	#tag : 'Browser'
}

{ #category : 'as yet unclassified' }
MiExportPropertyColumn class >> forProperty: aFM3Property [

	^ self new
		  name: aFM3Property name;
		  property: aFM3Property;
		  yourself
]

{ #category : 'testing' }
MiExportPropertyColumn >> isPropertyColumn [

	^ true
]

{ #category : 'private' }
MiExportPropertyColumn >> privatePrintValueFor: anEntity [
	^ anEntity propertyNamed: self property name
]

{ #category : 'accessing' }
MiExportPropertyColumn >> property [

	^ property
]

{ #category : 'accessing' }
MiExportPropertyColumn >> property: anObject [

	property := anObject
]
