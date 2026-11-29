"
I check architectural rule 4: when a browser receives new entities it passes them to its model. MiAbstractBrowser>>#followEntities: does it (specModel entities:), so I report the #followEntities: overrides of browsers that do not send super followEntities:.

Collaborators: MiAbstractArchitecturalRule (#isBrowser:); MiAbstractBrowser; Renraku, which gives me each method (class-side #checksMethod).
Invariants: only overrides in browsers are checked, not MiAbstractBrowser itself; the super send may be anywhere in the method (some browsers choose their model first).
Main API: #basicCheck:, #shouldCheckMethod:.
"
Class {
	#name : 'MiBrowserPassesEntitiesToModelRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#category : 'MooseIDE-ArchitecturalRules',
	#package : 'MooseIDE-ArchitecturalRules'
}

{ #category : 'testing - interest' }
MiBrowserPassesEntitiesToModelRule class >> checksClass [
	^ false
]

{ #category : 'testing - interest' }
MiBrowserPassesEntitiesToModelRule class >> checksMethod [
	^ true
]

{ #category : 'accessing' }
MiBrowserPassesEntitiesToModelRule class >> rationale [
	^ 'Rule 4: MiAbstractBrowser>>#followEntities: passes the received entities to the model (#entities:). A browser overriding #followEntities: must call super, so that its model always receives them.'
]

{ #category : 'accessing' }
MiBrowserPassesEntitiesToModelRule class >> ruleName [
	^ 'MooseIDE browser does not pass the received entities to its model'
]

{ #category : 'manifest' }
MiBrowserPassesEntitiesToModelRule class >> uniqueIdentifierName [
	^ 'MiBrowserPassesEntitiesToModelRule'
]

{ #category : 'running' }
MiBrowserPassesEntitiesToModelRule >> basicCheck: aMethod [

	^ (self shouldCheckMethod: aMethod) and: [
		  (aMethod ast allChildren anySatisfy: [ :node |
			   node isMessage and: [
				   node isSuperSend and: [ node selector = #followEntities: ] ] ]) not ]
]

{ #category : 'testing' }
MiBrowserPassesEntitiesToModelRule >> shouldCheckMethod: aMethod [

	^ aMethod selector = #followEntities: and: [
		  aMethod methodClass ~~ MiAbstractBrowser and: [
			  self isBrowser: aMethod methodClass ] ]
]
