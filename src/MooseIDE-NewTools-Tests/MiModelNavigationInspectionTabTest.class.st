Class {
	#name : 'MiModelNavigationInspectionTabTest',
	#superclass : 'TestCase',
	#instVars : [
		'browser',
		'inspectedModel'
	],
	#category : 'MooseIDE-NewTools-Tests',
	#package : 'MooseIDE-NewTools-Tests'
}

{ #category : 'tests' }
MiModelNavigationInspectionTabTest >> clickOnAllClasses [

	| navigationTreeTable |
	navigationTreeTable := browser presenterAt: #navigation.
	navigationTreeTable selectItem: navigationTreeTable roots first
]

{ #category : 'running' }
MiModelNavigationInspectionTabTest >> setUp [

	super setUp.

	inspectedModel := FamixStModel new
		                  newClassNamed: #C1;
		                  newClassNamed: #C2;
		                  yourself.

	browser := MiModelNavigationInspectionTab on: inspectedModel
]

{ #category : 'running' }
MiModelNavigationInspectionTabTest >> tearDown [

	browser withWindowDo: [ :window | window close ].

	super tearDown
]

{ #category : 'tests' }
MiModelNavigationInspectionTabTest >> testClickingOpensMooseGroup [

	self clickOnAllClasses.
	
	"Should be a MooseGroup"
	self assert: browser selectedObject isCollection.
	self assert: browser selectedObject isMooseObject.
	
	self assertCollection: browser selectedObject hasSameElements: (inspectedModel allWithType: FamixStClass)
]
