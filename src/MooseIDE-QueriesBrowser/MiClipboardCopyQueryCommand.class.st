Class {
	#name : 'MiClipboardCopyQueryCommand',
	#superclass : 'MiCommand',
	#category : 'MooseIDE-QueriesBrowser-Commands',
	#package : 'MooseIDE-QueriesBrowser',
	#tag : 'Commands'
}

{ #category : 'default' }
MiClipboardCopyQueryCommand class >> defaultDescription [

	^ 'Copy query to clipboard'
]

{ #category : 'default' }
MiClipboardCopyQueryCommand class >> defaultIconName [

	^ #smallCopy
]

{ #category : 'default' }
MiClipboardCopyQueryCommand class >> defaultName [

	^ 'Copy query to clipboard'
]

{ #category : 'executing' }
MiClipboardCopyQueryCommand >> execute [

	self application inform: 'Query code copied, use Cmd+V'.
	Clipboard clipboardText: (String streamContents: [ :aStream | self context query storeWithParentsOn: aStream ])
]
