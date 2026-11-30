"
I am the model of MiLogsBrowser.

Purpose: answer the displayed and selected entities of the logs browser. As the logs browser is a notebook with one MiBusLogBrowser per bus, I keep no state: I answer the entities and the selection of the page shown.

Collaborators:
- browser: MiLogsBrowser, which gives me the MiBusLogBrowser of its selected page (#selectedBusLogBrowser);
- the MiBusLogModel of that page, which keeps the logs and the selected logs.

Invariants:
- I have no state of my own;
- #entities and #miSelectedItem answer an empty collection when no page is selected.

Main API: #entities, #miSelectedItem.
"
Class {
	#name : 'MiLogsModel',
	#superclass : 'MiAbstractModel',
	#category : 'MooseIDE-Core-Logger',
	#package : 'MooseIDE-Core',
	#tag : 'Logger'
}

{ #category : 'accessing' }
MiLogsModel >> entities [
	"The logged entities of the bus shown in the selected page"

	^ browser selectedBusLogBrowser
		  ifNil: [ #(  ) ]
		  ifNotNil: [ :page | page specModel entities ]
]

{ #category : 'accessing' }
MiLogsModel >> miSelectedItem [
	"The selection of the bus log shown in the selected page"

	^ browser selectedBusLogBrowser
		  ifNil: [ #(  ) ]
		  ifNotNil: [ :page | page miSelectedItem ]
]
