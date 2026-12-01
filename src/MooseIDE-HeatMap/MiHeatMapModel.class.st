"
I am the model of MiHeatMapBrowser.

Purpose: keep the entities to display, the entities selected in the map, and what the heat map needs to show them: the children query, the start and end colors, and the color block, which computes the value used to color each child.

Collaborators:
- browser: MiHeatMapBrowser, which tells me the entities selected in the canvas (#selectedEntities:);
- the settings (MiHeatMapSettingsConfiguration): children query, start and end colors, and the source of the color block.

Invariants:
- the color block is a one-argument block (by default [ :entity | 1 ]); it is compiled from its source only when the settings are accepted, and an invalid source keeps the previous block;
- #selectedEntities (inherited) is always a collection (empty by default);
- #miSelectedItem answers #selectedEntities, or #entities when it is empty.

Main API:
- #entities, #entities:, #selectedEntities:, #miSelectedItem, #childrenFor:;
- #colorBlock, #colorBlockSource, #updateColorBlockFrom:, #startColor, #endColor;
- settings: #hasSettings, #currentConfiguration, #updateFromConfiguration:.
"
Class {
	#name : 'MiHeatMapModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'childrenQuery',
		'startColor',
		'endColor',
		'colorBlock',
		'colorBlockSource'
	],
	#category : 'MooseIDE-HeatMap-Model',
	#package : 'MooseIDE-HeatMap',
	#tag : 'Model'
}

{ #category : 'accessing' }
MiHeatMapModel class >> defaultColorBlockSource [

	^ '[ :entity | 1 ]'
]

{ #category : 'accessing' }
MiHeatMapModel class >> defaultEndColor [

	^ Color red
]

{ #category : 'accessing' }
MiHeatMapModel class >> defaultStartColor [

	^ Color white
]

{ #category : 'accessing' }
MiHeatMapModel >> childrenFor: anEntity [

	^ childrenQuery runOn: anEntity asMooseGroup
]

{ #category : 'accessing' }
MiHeatMapModel >> childrenQuery [

	^ childrenQuery
]

{ #category : 'accessing' }
MiHeatMapModel >> colorBlock [

	^ colorBlock
]

{ #category : 'accessing' }
MiHeatMapModel >> colorBlockSource [

	^ colorBlockSource
]

{ #category : 'private' }
MiHeatMapModel >> compile: aString ifError: aBlock [

	^ [ Smalltalk compiler evaluate: aString ]
		  on: Error
		  do: [ :err | aBlock value ]
]

{ #category : 'settings management' }
MiHeatMapModel >> currentConfiguration [

	^ MiHeatMapSettingsConfiguration new
		  childrenQuery: childrenQuery;
		  startColor: startColor;
		  endColor: endColor;
		  colorBlockSource: colorBlockSource;
		  yourself
]

{ #category : 'settings management' }
MiHeatMapModel >> defaultConfiguration [

	^ MiHeatMapSettingsConfiguration new
		  childrenQuery: self defaultChildrenQuery;
		  startColor: self class defaultStartColor;
		  endColor: self class defaultEndColor;
		  colorBlockSource: self class defaultColorBlockSource;
		  yourself
]

{ #category : 'accessing' }
MiHeatMapModel >> endColor [

	^ endColor
]

{ #category : 'testing' }
MiHeatMapModel >> hasSettings [

	^ true
]

{ #category : 'initialization' }
MiHeatMapModel >> initializeSettings [

	childrenQuery := self defaultChildrenQuery.
	startColor := self class defaultStartColor.
	endColor := self class defaultEndColor.
	colorBlockSource := self class defaultColorBlockSource.
	colorBlock := self
		              compile: colorBlockSource
		              ifError: [ [ :entity | 1 ] ]
]

{ #category : 'accessing' }
MiHeatMapModel >> miSelectedItem [
	"The entities selected in the map, or all the displayed entities when none is selected"

	^ selectedEntities ifEmpty: [ entities ]
]

{ #category : 'settings management' }
MiHeatMapModel >> settingsPresenterExtent [

	^ 450 @ 350
]

{ #category : 'accessing' }
MiHeatMapModel >> startColor [

	^ startColor
]

{ #category : 'settings management' }
MiHeatMapModel >> updateColorBlockFrom: aString [
	"Compile once, only on Settings-OK. Never let a syntax/runtime error during
	 compilation crash the settings dialog or destroy the previously working block."

	| newBlock |
	newBlock := self compile: aString ifError: [ nil ].
	((newBlock isKindOf: BlockClosure) and: [ newBlock numArgs = 1 ])
		ifTrue: [
				colorBlock := newBlock.
				colorBlockSource := aString ]
		ifFalse: [
				UIManager default inform:
					'Heat map: the color block is invalid (must be a 1-argument block, e.g. [ :entity | entity numberOfMethods ]).
The previous, working block was kept.' ]
]

{ #category : 'settings management' }
MiHeatMapModel >> updateFromConfiguration: aConfiguration [

	childrenQuery := aConfiguration childrenQuery.
	startColor := aConfiguration startColor.
	endColor := aConfiguration endColor.
	self updateColorBlockFrom: aConfiguration colorBlockSource.

	browser runVisualization
]
