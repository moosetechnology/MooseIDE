"
I test the import flow of MiImportModelFromGithubDialog with a stubbed privateImportModel: the imported models are checked not to be empty and are answered in a MiMooseModelsWrapper.
"
Class {
	#name : 'MiImportModelFromGithubDialogTest',
	#superclass : 'TestCase',
	#category : 'MooseIDE-Github-Importer-Tests-Tests',
	#package : 'MooseIDE-Github-Importer-Tests',
	#tag : 'Tests'
}

{ #category : 'tests' }
MiImportModelFromGithubDialogTest >> testImportModelWithEmptyModel [

	| presenter |
	presenter := MiImportModelFromGithubDialogStub new
		             importedModels: { FamixStModel new };
		             yourself.

	self should: [ presenter importModel ] raise: Error
]

{ #category : 'tests' }
MiImportModelFromGithubDialogTest >> testImportModelWithModels [

	| presenter modelsWrapper model |
	model := FamixStModel new.
	model newClassNamed: 'AClass'.
	presenter := MiImportModelFromGithubDialogStub new
		             importedModels: { model };
		             yourself.
	modelsWrapper := presenter importModel.

	self assert: modelsWrapper models size equals: 1.
	self assert: modelsWrapper models anyOne size equals: 1
]
