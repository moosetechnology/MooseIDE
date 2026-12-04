Extension { #name : 'SettingTreeBuilder' }

{ #category : '*MooseIDE-Roassal' }
SettingTreeBuilder >> miDualRange: aSymbol [
	^ self nodeClass: MiCoDualRangeSettingDeclaration name: aSymbol
]

{ #category : '*MooseIDE-Roassal' }
SettingTreeBuilder >> miRange: aSymbol [
	^ self nodeClass: MiCoRangeSettingDeclaration name: aSymbol
]
