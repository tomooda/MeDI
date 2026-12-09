"
# Syntax

I accept the following expressions.
```
MediAstBuilder buildWith: [:m |
m
	process: #P def: [:e | (m e: #eventA)~{#x}!4 -> ((m e: #eventB)?#y -> m stop)];
	process: #Q def: (m e: #eventB)!1 -> m stop | m stop;
	process: #R def: (m p:#P)~{1} <{#eventB}> (m p: #Q)]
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

{ #category : 'DSL' }
MediAstBuilder >> channel: aSymbolOrArray [

	aSymbolOrArray isArray ifTrue: [ aSymbolOrArray do: [ :symbol | self channel: symbol ] ].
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
MediAstBuilder >> v: aSymbol [

	^ MediVariable identifier: aSymbol
]
