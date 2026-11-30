"
I am the model of MiBusLogBrowser.

Purpose: give access to the logs of one bus (the entities propagated on it) and keep the logs selected in the browser.

Collaborators:
- browser: MiBusLogBrowser, which sets my logger when it follows its bus, and my selected logs when its list selection changes;
- logger: the MiLogger of the bus, which holds the logs (MiSelectedEntityLog), the most recent first.

Invariants:
- #logs, #entities and #selectedLogs answer empty collections until a logger is set or logs are selected;
- #miSelectedItem answers the entities of the selected logs, collections flattened;
- clearing or removing logs empties the selection.

Main API:
- #logger, #logger:, #logs, #entities;
- #selectedLogs, #selectedLogs:, #miSelectedItem;
- #clearLogs, #removeSelectedLogs.
"
Class {
	#name : 'MiBusLogModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'logger',
		'selectedLogs'
	],
	#category : 'MooseIDE-Core-Logger',
	#package : 'MooseIDE-Core',
	#tag : 'Logger'
}

{ #category : 'actions' }
MiBusLogModel >> clearLogs [

	logger ifNotNil: [ logger clean ].
	selectedLogs := #(  )
]

{ #category : 'accessing' }
MiBusLogModel >> entities [
	"The entities of the displayed logs (an entity may itself be a collection)"

	^ self logs collect: [ :log | log entity ]
]

{ #category : 'accessing' }
MiBusLogModel >> logger [

	^ logger
]

{ #category : 'accessing' }
MiBusLogModel >> logger: aMiLogger [

	logger := aMiLogger
]

{ #category : 'accessing' }
MiBusLogModel >> logs [
	"The logs of the bus, the most recent first"

	^ logger ifNil: [ #(  ) ] ifNotNil: [ logger logs ]
]

{ #category : 'accessing' }
MiBusLogModel >> miSelectedItem [
	"The entities of the selected logs, collections flattened"

	| flattened |
	flattened := OrderedCollection new.
	self selectedLogs do: [ :aLog |
		aLog entity isCollection
			ifTrue: [ flattened addAll: aLog entity ]
			ifFalse: [ flattened add: aLog entity ] ].
	^ flattened
]

{ #category : 'actions' }
MiBusLogModel >> removeSelectedLogs [

	logger ifNotNil: [ logger removeLog: self selectedLogs ].
	selectedLogs := #(  )
]

{ #category : 'accessing' }
MiBusLogModel >> selectedLogs [

	^ selectedLogs ifNil: [ #(  ) ]
]

{ #category : 'accessing' }
MiBusLogModel >> selectedLogs: aCollection [

	selectedLogs := aCollection
]
