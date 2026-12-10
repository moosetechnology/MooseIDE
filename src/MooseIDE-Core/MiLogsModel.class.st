"
I am the model of MiLogsBrowser.

Purpose: answer the selected entities of the logs browser. As the logs browser is a notebook with one MiBusLogBrowser per bus, I keep no state of my own: I answer the selection of the page shown. The logs browser follows no entities, so the inherited #entities stays empty.

Collaborators:
- browser: MiLogsBrowser, which gives me the MiBusLogBrowser of its selected page (#selectedBusLogBrowser);
- the MiBusLogModel of that page, which keeps the logs and the selected logs.

Invariants:
- I have no state besides the inherited #entities, which stays empty;
- #miSelectedEntities answers an empty collection when no page is selected.

Main API: #miSelectedEntities.
"
Class {
	#name : 'MiLogsModel',
	#superclass : 'MiAbstractModel',
	#category : 'MooseIDE-Core-Logger',
	#package : 'MooseIDE-Core',
	#tag : 'Logger'
}

{ #category : 'accessing' }
MiLogsModel >> miSelectedEntities [
	"The selection of the bus log shown in the selected page"

	^ browser selectedBusLogBrowser
		  ifNil: [ #(  ) ]
		  ifNotNil: [ :page | page miSelectedEntities ]
]
