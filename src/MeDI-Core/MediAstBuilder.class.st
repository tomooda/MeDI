"
# Syntax

I accept the following expressions.
```
MediAstBuilder buildWith: [:m |
m
	channel: {#eventA . #eventB};
	process: #P def: (m e: #eventA)!{1} -> m stop | m stop;
	process: #Q def: [:x | (m e: #eventB)~{x} -> ((m e: #eventA)?[:y | m stop])];
	process: #R def: (m p:#P) <{#eventB}> ((m p: #Q)~{1}). ^ m]
```
"
Class {
	#name : 'MediAstBuilder',
	#superclass : 'Object',
	#instVars : [
		'processes',
		'channels'
	],
	#category : 'MeDI-Core-Builder',
	#package : 'MeDI-Core',
	#tag : 'Builder'
}

{ #category : 'building' }
MediAstBuilder class >> buildWith: aBlock [

	^ aBlock value: self new
]

{ #category : 'examples' }
MediAstBuilder class >> exampleScheduler [

	MediAstBuilder buildWith: [ :m |
			| n start end program schedule |
			n := 4.
			m channel: { #start. #end }.
			start := m e: #start.
			end := m e: #end.
			program := m p: #Program.
			schedule := m p: #Schedule.
			m
				process: #Program def: [ :pid | start ~ { pid } -> (end ~ { pid }) -> (program ~ { pid }) ];
				process: #Schedule def: [ :pid | start ~ { pid } -> (schedule ~ { (pid \\ n + 1) }) ];
				process: #System
				def: program ~ { 1 } // (program ~ { 2 }) // (program ~ { 3 }) // (program ~ { 4 }) < { #start } > (schedule ~ { 1 }).
			m inspect ]
]

{ #category : 'DSL' }
MediAstBuilder >> channel: aSymbolOrArray [

	aSymbolOrArray isArray ifTrue: [
			aSymbolOrArray do: [ :symbol | self channel: symbol ].
			^ self ].
	(channels includes: aSymbolOrArray) ifTrue: [ ^ self duplicatedChannelDeclarationError: aSymbolOrArray ].
	channels add: aSymbolOrArray
]

{ #category : 'signalling' }
MediAstBuilder >> duplicatedChannelDeclarationError: aSymbol [

	^ self error: 'Channel name ' , aSymbol storeString , ' is already declared.'
]

{ #category : 'signalling' }
MediAstBuilder >> duplicatedEventDeclarationError: aSymbol [

	^ self error: 'Event name ' , aSymbol storeString , ' is already declared.'
]

{ #category : 'signalling' }
MediAstBuilder >> duplicatedProcessDefinitionError: aSymbol [

	^ self error: 'Process name ' , aSymbol storeString , ' is already defined.'
]

{ #category : 'DSL' }
MediAstBuilder >> e: aSymbol [

	^ MediEvent channel: aSymbol
]

{ #category : 'DSL' }
MediAstBuilder >> event: aSymbolOrArray [

	aSymbolOrArray isArray ifTrue: [ aSymbolOrArray do: [ :symbol | self event: symbol ] ].
	(channels includes: aSymbolOrArray) ifTrue: [ ^ self duplicatedEventDeclarationError: aSymbolOrArray ].
	channels add: aSymbolOrArray
]

{ #category : 'testing' }
MediAstBuilder >> hasChannel: aSymbol [

	^ channels includes: aSymbol
]

{ #category : 'testing' }
MediAstBuilder >> hasProcess: aSymbol [

	^ processes includesKey: aSymbol
]

{ #category : 'initialization' }
MediAstBuilder >> initialize [

	super initialize.
	channels := Set new.
	processes := Dictionary new
]

{ #category : 'DSL' }
MediAstBuilder >> p: aSymbol [

	^ MediProcessName identifier: aSymbol asSymbol
]

{ #category : 'DSL' }
MediAstBuilder >> process: aSymbol def: aMediProcessOrBlock [

	| name |
	name := aSymbol asSymbol.
	^ processes at: name ifPresent: [ self duplicatedProcessDefinitionError: name ] ifAbsentPut: [ aMediProcessOrBlock ]
]

{ #category : 'accessing' }
MediAstBuilder >> processAt: aSymbol [

	^ processes at: aSymbol
]

{ #category : 'signalling' }
MediAstBuilder >> processDefinitionNameMissingError [

	^ self error: 'Process name should be given as a symbol (no arguments) or a block (parametric).'
]

{ #category : 'DSL' }
MediAstBuilder >> skip [

	^ MediSkip current
]

{ #category : 'DSL' }
MediAstBuilder >> stop [

	^ MediStop current
]

{ #category : 'DSL' }
MediAstBuilder >> tick [

	^ MediTickEvent current
]
