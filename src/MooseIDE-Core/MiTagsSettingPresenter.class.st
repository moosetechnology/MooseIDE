"
I let the user choose tags among those of the configuration: all, some or none of them. Each tag is shown with its name and its color icon.

Collaborators:
- the configuration, which answers #availableTags and keeps the chosen tags (#tags) and the selection mode (#tagsMode);
- the application, which answers the icon of a tag (#iconForTag:).

Invariants:
- I have no label nor help of my own: the caller gives them (#label:, #help:), since the meaning of the chosen tags depends on the visualization;
- #selectItem: and #unselectItem: change the configuration's collection of chosen tags in place.

Main API: that of MiAbstractSelectableSettingPresenter.
"
Class {
	#name : 'MiTagsSettingPresenter',
	#superclass : 'MiAbstractSelectableSettingPresenter',
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'initialization' }
MiTagsSettingPresenter >> allItems [

	^ configuration availableTags
]

{ #category : 'initialization' }
MiTagsSettingPresenter >> displayItem: aTag [

	^ aTag name
]

{ #category : 'initialization' }
MiTagsSettingPresenter >> iconColumn [

	^ SpImageTableColumn evaluated: [ :tag |
		  self application iconForTag: tag ]
]

{ #category : 'initialization' }
MiTagsSettingPresenter >> selectAll [

	configuration tags: configuration availableTags
]

{ #category : 'api - selection' }
MiTagsSettingPresenter >> selectItem: aTag [

	configuration tags add: aTag
]

{ #category : 'initialization' }
MiTagsSettingPresenter >> selectNone [

	configuration tags: OrderedCollection new
]

{ #category : 'initialization' }
MiTagsSettingPresenter >> selectedItems [

	^ configuration tags
]

{ #category : 'accessing' }
MiTagsSettingPresenter >> selectionMode [

	^ configuration tagsMode
]

{ #category : 'accessing' }
MiTagsSettingPresenter >> selectionMode: aSymbol [

	configuration tagsMode: aSymbol
]

{ #category : 'api - selection' }
MiTagsSettingPresenter >> unselectItem: aTag [

	configuration tags remove: aTag
]
