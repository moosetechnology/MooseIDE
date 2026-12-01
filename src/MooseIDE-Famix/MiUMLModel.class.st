"
I am the model of MiUMLBrowser.

Purpose: keep the types shown in the UML diagram, the selected ones, and whether to show their attributes and methods.

Collaborators:
- browser: MiUMLBrowser, which sets the selected types (#selectedEntities:) when one is clicked or several are box-selected in the diagram;
- the settings: show attributes, show methods (defaults on my class side).

Invariants:
- #selectedEntities (inherited) is always a collection (empty by default and after #unselectAll, done when new entities are received);
- #miSelectedItem answers #selectedEntities, or all the displayed types when it is empty.

Main API:
- #entities, #entities:, #selectedEntities, #selectedEntities:, #unselectAll, #miSelectedItem;
- #showAttributes, #showAttributes:, #showMethods, #showMethods:;
- settings: #hasSettings, #currentConfiguration, #updateFromConfiguration:.
"
Class {
	#name : 'MiUMLModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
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
MiUMLModel >> entities: aCollection [

	super entities: aCollection asMooseSpecializedGroup
]

{ #category : 'testing' }
MiUMLModel >> hasSettings [

	^ true
]

{ #category : 'initialization' }
MiUMLModel >> initialize [

	super initialize.
	showAttributes := true.
	showMethods := false
]

{ #category : 'accessing' }
MiUMLModel >> miSelectedItem [
	"The types selected in the diagram, or all the displayed types when none is selected"

	^ selectedEntities ifEmpty: [ entities ]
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

	selectedEntities := #(  )
]

{ #category : 'settings management' }
MiUMLModel >> updateFromConfiguration: aConfiguration [

	showAttributes := aConfiguration showAttributes.
	showMethods := aConfiguration showMethods.
	browser runVisualization
]
