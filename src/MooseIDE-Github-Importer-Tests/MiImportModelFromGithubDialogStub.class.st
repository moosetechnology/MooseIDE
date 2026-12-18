"
I am a MiImportModelFromGithubDialog whose privateImportModel answers canned models without downloading anything, to test the import flow of the dialog.
"
Class {
	#name : 'MiImportModelFromGithubDialogStub',
	#superclass : 'MiImportModelFromGithubDialog',
	#instVars : [
		'importedModels'
	],
	#category : 'MooseIDE-Github-Importer-Tests-Tests',
	#package : 'MooseIDE-Github-Importer-Tests',
	#tag : 'Tests'
}

{ #category : 'accessing' }
MiImportModelFromGithubDialogStub >> importedModels [

	^ importedModels
]

{ #category : 'accessing' }
MiImportModelFromGithubDialogStub >> importedModels: aCollection [

	importedModels := aCollection
]

{ #category : 'action' }
MiImportModelFromGithubDialogStub >> privateImportModel [

	^ MiMooseModelsWrapper models: importedModels
]
