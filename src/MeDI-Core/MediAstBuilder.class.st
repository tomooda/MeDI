"
# Syntax

I accept the following expressions.
```
m := MediAstBuilder new.
m
	process: #P params: {#x} def: (m e: #eventA)~{#x}!4 -> ((m e: #eventB)?#y -> m stop);
	process: #Q def: (m e: #eventB)!1 -> m stop | m stop;
	process: #R def: (m p:#P)~{1} <{#eventB}> (m p: #Q)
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
MediAstBuilder >> process: aSymbolOrBlock def: aMediProcess [

	| name params |
	aSymbolOrBlock isBlock ifTrue: [
			params := aSymbolOrBlock argumentNames collect: [ :parameter | MediParameter identifier: parameter ].
			name := aSymbolOrBlock valueWithArguments: params ].
	aSymbolOrBlock isSymbol ifTrue: [
			params := nil.
			name := aSymbolOrBlock ].
	name ifNil: [ ^ self processDefinitionNameMissingError ].
	(processes at: name ifAbsent: [ nil ]) ifNotNil: [ ^ self duplicatedProcessDefinitionError: name ].
	processes at: name put: params -> aMediProcess
]

{ #category : 'DSL' }
MediAstBuilder >> process: aSymbol params: anArrayOfSymbol def: aMediProcess [

	| name params |
	params := anArrayOfSymbol collect: [ :symbol | MediParameter identifier: symbol ].
	name := aSymbol asSymbol.
	(processes at: name ifAbsent: [ nil ]) ifNotNil: [ ^ self duplicatedProcessDefinitionError: name ].
	processes at: name put: params -> aMediProcess
]

{ #category : 'accessing' }
MediAstBuilder >> processAt: aSymbol ifPresent: aBlock [

	| assoc |
	assoc := processes at: aSymbol ifAbsent: [ ^ nil ].
	^ aBlock value: assoc key value: assoc value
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
