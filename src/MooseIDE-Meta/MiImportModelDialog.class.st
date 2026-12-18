"
Abstract class for model import dialogs
"
Class {
	#name : 'MiImportModelDialog',
	#superclass : 'MiPresenter',
	#category : 'MooseIDE-Meta-Import',
	#package : 'MooseIDE-Meta',
	#tag : 'Import'
}

{ #category : 'opening' }
MiImportModelDialog class >> open [

	<script>
	^ self new
		  openDialog;
		  yourself
]

{ #category : 'accessing' }
MiImportModelDialog class >> windowExtent [

	self subclassResponsibility
]

{ #category : 'action' }
MiImportModelDialog >> importModel [

	| mooseModel |
	mooseModel := self privateImportModel.

	"Check if the model is empty. We are using size to optimize the code."
	(mooseModel size - (mooseModel allUsing: FamixTSourceLanguage) size)
		isZero ifTrue: [ 
		self error: 'Something is wrong, the imported model appears to be empty' ].

	^ mooseModel
]

{ #category : 'action' }
MiImportModelDialog >> importModelStep1Import [

	^ [ self importModel ] onErrorDo: [ :err |
		    (MorphicUIManager new
        confirm: ('Import error: ' , err messageText)
        trueChoice: 'Ignore'
        falseChoice: nil
        cancelChoice: 'Debug'
        default: false)
    ifNil: [ err pass ]
	 ifNotNil: [  ].
	]
]

{ #category : 'action' }
MiImportModelDialog >> importModelStep2Install: mooseModel [
	"A model imported when no other model exists is propagated (see #propagateFirstModel:)"

	| isFirstModel |
	mooseModel ifNil: [ ^ self ].
	isFirstModel := MooseModel root isEmpty.
	mooseModel installWithCache: self shouldCreateCache.
	self withWindowDo: [ :window | window close ].
	self updateBrowserWith: mooseModel.
	isFirstModel ifTrue: [ self propagateFirstModel: mooseModel ]
]

{ #category : 'action' }
MiImportModelDialog >> importModelThenCloseDialogWindow [

	| mooseModel aJob |
	[ self validateImportForm ] onErrorDo: [ :err |
		UIManager default alert: 'Invalid input: ' , err messageText.
		^ self ].

		aJob := [ :job |
		        job title: 'Importing model'.
		        mooseModel := self importModelStep1Import.
		        job currentValue: 50.
		        self importModelStep2Install: mooseModel ] asJob.

		[ aJob run ] forkAt: Processor userBackgroundPriority.
		self withWindowDo: [ :window | window close ].
	

]

{ #category : 'initialization' }
MiImportModelDialog >> initializeDialogWindow: aDialog [

	| button |
	button := nil.
	aDialog initialExtent: self class windowExtent.
	button := aDialog addButton: 'Cancel' do: [ :dialog | dialog close ].
	aDialog
		 addButton: 'Import'
		 do: [ self importModelThenCloseDialogWindow ].
]

{ #category : 'action' }
MiImportModelDialog >> privateImportModel [

	self subclassResponsibility
]

{ #category : 'action' }
MiImportModelDialog >> propagateFirstModel: mooseModel [
	"Propagates the first model imported, as the Propagate button of the models browser would: on its buses, without the stubs when it filters them.
	An import of several models (a MiMooseModelsWrapper) propagates nothing: which one the user wants is not known. A wrapper holding one model is a single model."

	| model modelsBrowser |
	model := self singleModelIn: mooseModel.
	model ifNil: [ ^ self ].
	modelsBrowser := self application currentModelsBrowser.
	modelsBrowser updateForNewModel: model.
	self application miPropagate: modelsBrowser miSelectedItemToPropagate on: modelsBrowser buses
]

{ #category : 'testing' }
MiImportModelDialog >> shouldCreateCache [

	^ self application currentModelsBrowser specModel shouldCreateCache 
]

{ #category : 'action' }
MiImportModelDialog >> singleModelIn: anImportResult [
	"The Moose model an import created, or nil when it created several"

	(anImportResult isKindOf: MiMooseModelsWrapper) ifFalse: [ ^ anImportResult ].
	^ anImportResult models size = 1
		  ifTrue: [ anImportResult models first ]
		  ifFalse: [ nil ]
]

{ #category : 'action' }
MiImportModelDialog >> updateBrowserWith: mooseModel [

	self application currentModelsBrowser updateForNewModel: mooseModel
]

{ #category : 'action' }
MiImportModelDialog >> validateImportForm [
	"checks that required fields are properly filled in"
	self subclassResponsibility 
]

{ #category : 'accessing' }
MiImportModelDialog >> windowTitle [ 

	^ self class title 
	
]
