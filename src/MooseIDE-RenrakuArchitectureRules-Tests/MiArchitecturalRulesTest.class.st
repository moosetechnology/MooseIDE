"
I run every concrete MiAbstractArchitecturalRule over the classes of all the MooseIDE-* packages and fail when a rule reports a hit, so that CI rejects architectural violations.

Collaborators: MiAbstractArchitecturalRule and its subclasses (the rules); Renraku (#check: on each rule, and TheManifestBuilder to honour manifest bans); PackageOrganizer (the packages to check).
Invariants: no list of known violations. An exception goes through the rule itself or a Renraku manifest ban. Class rules (checksClass) are applied to every class, method rules (checksMethod) to the instance- and class-side methods. All hits are collected, and the test fails once with a message naming each rule and each offending class or method.
Main API: #testNoArchitecturalRuleHit; helpers #rules, #entitiesFor:, #hitsOf:on:, #isBanned:on:.
"
Class {
	#name : 'MiArchitecturalRulesTest',
	#superclass : 'TestCase',
	#category : 'MooseIDE-RenrakuArchitectureRules-Tests',
	#package : 'MooseIDE-RenrakuArchitectureRules-Tests'
}

{ #category : 'helpers' }
MiArchitecturalRulesTest >> entitiesFor: aRule [
	"The classes or methods of the MooseIDE-* packages that aRule checks"

	| classes |
	classes := (PackageOrganizer default packages select: [ :package | package name beginsWith: 'MooseIDE-' ]) flatCollect: [
		           :package | package definedClasses ].
	aRule class checksClass ifTrue: [ ^ classes ].
	aRule class checksMethod ifTrue: [ ^ classes flatCollect: [ :class | class localMethods , class class localMethods ] ].
	^ #(  )
]

{ #category : 'helpers' }
MiArchitecturalRulesTest >> hitsOf: aRule on: anEntity [
	"Descriptions of the hits of aRule on anEntity, naming both"

	^ (aRule check: anEntity) collect: [ :critique |
		  String streamContents: [ :stream | stream << aRule class ruleName << ' -> ' << anEntity printString ] ]
]

{ #category : 'helpers' }
MiArchitecturalRulesTest >> isBanned: aRule on: anEntity [
	"Same test as ReCriticEngine: a rule banned in a manifest is skipped"

	| builder |
	builder := TheManifestBuilder new.
	^ (builder manifestOf: anEntity) isNotNil and: [
		  anEntity banChecksForValidation anySatisfy: [ :banLevel | builder bansRule: aRule for: banLevel ] ]
]

{ #category : 'helpers' }
MiArchitecturalRulesTest >> rules [
	"One instance of each concrete architectural rule"

	^ MiAbstractArchitecturalRule allSubclasses select: [ :each | each isAbstract not ] thenCollect: [ :each | each new ]
]

{ #category : 'tests' }
MiArchitecturalRulesTest >> testNoArchitecturalRuleHit [

	| hits |
	hits := OrderedCollection new.
	self rules do: [ :rule |
			(self entitiesFor: rule) do: [ :entity |
				(self isBanned: rule on: entity) ifFalse: [ hits addAll: (self hitsOf: rule on: entity) ] ] ].
	self assert: hits isEmpty description: [
			String streamContents: [ :stream |
					stream << hits size printString << ' architectural rule hit(s):'.
					hits do: [ :hit |
							stream
								cr;
								<< hit ] ] ]
]
