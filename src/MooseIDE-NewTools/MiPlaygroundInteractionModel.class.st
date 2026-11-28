"
I am the interaction model of the Moose playground pages. As my superclass, I am used in playgrounds to access bindings.

Purpose: make the playground work in the MooseIDE application.

Collaborators:
- StPlaygroundInteractionModel, my superclass, which holds the bindings of the page;
- MiApplication: I answer MiApplication current as the application of the page.

Invariants: I am not a browser model.

Main API: #application, and the bindings protocol of my superclass (#addBinding:, #bindingOf:, ...).
"
Class {
	#name : 'MiPlaygroundInteractionModel',
	#superclass : 'StPlaygroundInteractionModel',
	#category : 'MooseIDE-NewTools-Playground',
	#package : 'MooseIDE-NewTools',
	#tag : 'Playground'
}

{ #category : 'as yet unclassified' }
MiPlaygroundInteractionModel >> application [

	^ MiApplication current
]
