"
I let the user hide the megamorphic invocations of the architectural map: those with more candidates than a threshold (e.g. #new, #add:). A check box turns hiding on; the threshold field and its labels are shown only while it is on.

Collaborators:
- the configuration, which answers and stores the choice (#hideMegamorphicInvocations, #hideMegamorphicInvocations:) and the threshold (#megamorphicTreshold, #megamorphicTreshold:);
- my owner, whose layout I set again when the threshold field appears or disappears, so that it is recomputed.

Invariants:
- the threshold is at least 1.

Main API: #label and #help, on the instance side.
"
Class {
	#name : 'MiMegamorphicInvocationsSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'checkbox',
		'tresholdField',
		'tresholdLabel',
		'invocationsLabel'
	],
	#category : 'MooseIDE-ArchitecturalMap-Model',
	#package : 'MooseIDE-ArchitecturalMap',
	#tag : 'Model'
}

{ #category : 'layout' }
MiMegamorphicInvocationsSettingPresenter >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		  spacing: 5;
		  add: checkbox width: 25;
		  add: tresholdLabel expand: false fill: true;
		  add: tresholdField width: 75;
		  add: invocationsLabel expand: false fill: true;
		  yourself
]

{ #category : 'accessing' }
MiMegamorphicInvocationsSettingPresenter >> help [

	^ 'Hide invocations if they have more than a specified number of candidates. Examples: #new, #add:'
]

{ #category : 'initialization' }
MiMegamorphicInvocationsSettingPresenter >> initializePresenters [

	super initializePresenters.
	checkbox := self newCheckBox
		            help: self help;
		            state: configuration hideMegamorphicInvocations;
		            whenChangedDo: [ :state |
				            configuration hideMegamorphicInvocations: state.
				            tresholdLabel visible: state.
				            tresholdField visible: state.
				            invocationsLabel visible: state.
				            self owner layout: self owner layout "Yes, we have to do this, or there will be a computation failure" ].

	tresholdLabel := 'Treshold:' asPresenter
		                 help: 'Number of candidates to be megamorphic';
		                 visible: configuration hideMegamorphicInvocations;
		                 yourself.

	tresholdField := self newNumberInput
		                 help: 'Number of candidates to be megamorphic';
		                 minimum: 1;
		                 number: configuration megamorphicTreshold;
		                 whenNumberChangedDo: [ :number |
			                 configuration megamorphicTreshold: number ];
		                 visible: configuration hideMegamorphicInvocations;
		                 yourself.

	invocationsLabel := self newLabel
		                    label: 'Invocations';
		                    visible: configuration hideMegamorphicInvocations;
		                    yourself
]

{ #category : 'accessing' }
MiMegamorphicInvocationsSettingPresenter >> label [

	^ 'Hide megamorphic invocations'
]
