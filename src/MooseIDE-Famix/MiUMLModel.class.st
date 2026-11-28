"
I am the model of MiUMLBrowser.

Purpose: keep the types shown in the UML diagram, the selected one, and whether to show their attributes and methods.

Collaborators:
- browser: MiUMLBrowser;
- the settings: show attributes, show methods (defaults on my class side).

Invariants:
- #miSelectedItem is not implemented yet (it is still the subclassResponsibility of MiAbstractModel); the browser propagates the selection of the diagram or the displayed types.

Main API:
- #entities, #entities:, #selected, #selected:, #unselectAll;
- #showAttributes, #showAttributes:, #showMethods, #showMethods:;
- settings: #hasSettings, #currentConfiguration, #updateFromConfiguration:.
"
Class {
	#name : 'MiUMLModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'entities',
		'selected',
		'showAttributes',
		'showMethods'
	],
	#category : 'MooseIDE-Famix-UML',
	#package : 'MooseIDE-Famix',
	#tag : 'UML'
}

{ #category : 'settings management' }
MiUMLModel class >> defaultConfiguration [

	^ MiUMLSettingsConfiguration new
		  showAttributes: self defaultShowAttributes ;
		  showMethods: self defaultShowMethods ;
		  yourself
]

{ #category : 'settings management' }
MiUMLModel class >> defaultShowAttributes [

	^true
]

{ #category : 'settings management' }
MiUMLModel class >> defaultShowMethods [

	^false
]

{ #category : 'settings management' }
MiUMLModel >> currentConfiguration [

	^ MiUMLSettingsConfiguration new
		  showAttributes: showAttributes;
		  showMethods: showMethods;
		  yourself
]

{ #category : 'settings management' }
MiUMLModel >> defaultConfiguration [

	^ self class defaultConfiguration
]

{ #category : 'accessing' }
MiUMLModel >> entities [

	^ entities
]

{ #category : 'accessing' }
MiUMLModel >> entities: anObject [

	entities := anObject
]

{ #category : 'testing' }
MiUMLModel >> hasSettings [

	^ true
]

{ #category : 'initialization' }
MiUMLModel >> initialize [

	showAttributes := true.
	showMethods := false
]

{ #category : 'accessing' }
MiUMLModel >> selected [

	^ selected
]

{ #category : 'accessing' }
MiUMLModel >> selected: anObject [

	selected := anObject
]

{ #category : 'accessing' }
MiUMLModel >> showAttributes [

	^ showAttributes
]

{ #category : 'accessing' }
MiUMLModel >> showAttributes: aBoolean [

	showAttributes := aBoolean
]

{ #category : 'accessing' }
MiUMLModel >> showMethods [

	^ showMethods
]

{ #category : 'accessing' }
MiUMLModel >> showMethods: aBoolean [

	showMethods := aBoolean
]

{ #category : 'api - selection' }
MiUMLModel >> unselectAll [

	selected := nil
]

{ #category : 'settings management' }
MiUMLModel >> updateFromConfiguration: aConfiguration [

	showAttributes := aConfiguration showAttributes.
	showMethods := aConfiguration showMethods.
	browser runVisualization
]
