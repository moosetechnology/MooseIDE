"
I am the abstract superclass of the setting presenters that let the user choose colors with a color picker.

Collaborators:
- the configuration (a MiAbstractSettingsConfiguration subclass), where my subclasses read and store the colors;
- the Spec color picker (#newColorPicker), opened in a dialog.

Invariants:
- while the dialog is open, each color change is applied at once (preview) to the button and, through the action block, to the configuration; cancelling the dialog applies the original color again;
- parentButton and actionBlock are those of the last opened dialog.

Main API:
- #openColorPickerFrom:on:action:, for the buttons of my subclasses.
"
Class {
	#name : 'MiAbstractColorSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'parentButton',
		'actionBlock'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'actions' }
MiAbstractColorSettingPresenter >> openColorPickerFrom: aButton on: aColor action: aBlock [
	"Open a color-picker dialog anchored to aButton, initialized to aColor.
	 aBlock is evaluated with the picked color as the user changes it (live preview),
	 and again with the original color if the dialog is cancelled (reverting the preview)."

	| picker dialog originalColor |
	originalColor := aColor.
	parentButton := aButton.
	actionBlock := aBlock.

	picker := aButton newColorPicker.
	picker
		setColor: aColor;
		whenColorChangedDo: [ :newColor | self updateTo:newColor ].

	dialog := picker asDialogWindow.
	dialog
		title: 'Choose a color';
		initialExtent: 350 @ 500;
		okAction: [
				dialog beOk.
				dialog close ];
		cancelAction: [
				self updateTo: originalColor.
				dialog beCancel.
				dialog close ].

	dialog open
]

{ #category : 'actions' }
MiAbstractColorSettingPresenter >> updateTo: aColor [

	parentButton color: aColor.
	actionBlock value: aColor.
	self update
]
