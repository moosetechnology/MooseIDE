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
	#name : 'MiExportPropertyColumnModel',
	#superclass : 'MiExportAbstractColumnModel',
	#instVars : [
		'property'
	],
	#category : 'MooseIDE-Export-Browser',
	#package : 'MooseIDE-Export',
	#tag : 'Browser'
}

{ #category : 'as yet unclassified' }
MiExportPropertyColumnModel class >> forProperty: aFM3Property [

	^ self new
		  name: aFM3Property name;
		  property: aFM3Property;
		  yourself
]

{ #category : 'testing' }
MiExportPropertyColumnModel >> isPropertyColumn [

	^ true
]

{ #category : 'private' }
MiExportPropertyColumnModel >> privatePrintValueFor: anEntity [
	^ anEntity propertyNamed: self property name
]

{ #category : 'accessing' }
MiExportPropertyColumnModel >> property [

	^ property
]

{ #category : 'accessing' }
MiExportPropertyColumnModel >> property: anObject [

	property := anObject
]
