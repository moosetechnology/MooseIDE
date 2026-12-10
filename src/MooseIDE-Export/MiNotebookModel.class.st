"
I am the model of MiNotebookBrowser.

Purpose: keep the Moose model of the notebook, on which the code cells work.

Collaborators:
- browser: MiNotebookBrowser, which sets the Moose model of the entity it receives.

Invariants:
- #entities answers the received entities; #miSelectedEntities answers their Moose model (itself a collection of entities);
- only the mooseModel slot is used; the other slots (textEditedSource, needToUpdate, micDocument, cellList, context, generatedDocument) are not used by any method.

Main API: #mooseModel:, #entities, #miSelectedEntities.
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
MiNotebookModel >> entities: aCollection [

	super entities: aCollection.
	mooseModel := self mooseModelOf: aCollection
]

{ #category : 'accessing' }
MiNotebookModel >> miSelectedEntities [
	"The Moose model of the notebook, itself a collection of entities"

	^ mooseModel ifNil: [ #(  ) ]
]

{ #category : 'actions' }
MiNotebookModel >> mooseModel: aMooseModel [

	mooseModel := aMooseModel
]
