"
I am the model of MiBusLogBrowser.

Purpose: give access to the logs of one bus (the entities propagated on it) and keep the logs selected in the browser.

Collaborators:
- browser: MiBusLogBrowser, which sets my logger when it follows its bus, and my selected logs when its list selection changes;
- logger: the MiLogger of the bus, which holds the logs (MiSelectedEntitiesLog), the most recent first.

Invariants:
- #entities holds the entities last received from the bus (inherited); the logs hold everything propagated on it;
- #logs and #selectedLogs answer empty collections until a logger is set or logs are selected;
- #miSelectedEntities answers the entities of the selected logs, collections flattened;
- clearing or removing logs empties the selection.

Main API:
- #logger, #logger:, #logs;
- #selectedLogs, #selectedLogs:, #miSelectedEntities;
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
MiBusLogModel >> entitiesForActions [
	"The bus log works only on the entities of the selected logs: with no log selected, there is nothing to act on (its #entities are computed from all the logs, not received to be acted on)"

	^ self miSelectedEntities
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
MiBusLogModel >> miSelectedEntities [
	"The entities of the selected logs, collections flattened"

	| flattened |
	flattened := OrderedCollection new.
	self selectedLogs do: [ :aLog |
		aLog entities isCollection
			ifTrue: [ flattened addAll: aLog entities ]
			ifFalse: [ flattened add: aLog entities ] ].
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
