"
I am the model of MiNotebookBrowser.

Purpose: keep the Moose model of the notebook, on which the code cells work.

Collaborators:
- browser: MiNotebookBrowser, which sets the Moose model of the entity it receives.

Invariants:
- #entities and #miSelectedItem answer the Moose model (not a collection of entities);
- only the mooseModel slot is used; the other slots (textEditedSource, needToUpdate, micDocument, cellList, context, generatedDocument) are not used by any method.

Main API: #mooseModel:, #entities, #miSelectedItem.
"
Class {
	#name : 'MiNotebookModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'mooseModel',
		'textEditedSource',
		'needToUpdate',
		'micDocument',
		'cellList',
		'context',
		'generatedDocument'
	],
	#category : 'MooseIDE-Export-Notebook',
	#package : 'MooseIDE-Export',
	#tag : 'Notebook'
}

{ #category : 'accessing' }
MiNotebookModel >> entities [

	^ mooseModel
]

{ #category : 'accessing' }
MiNotebookModel >> miSelectedItem [

	^ self entities
]

{ #category : 'actions' }
MiNotebookModel >> mooseModel: aMooseModel [

	mooseModel := aMooseModel
]
