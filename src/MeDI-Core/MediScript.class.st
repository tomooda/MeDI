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
	#name : 'MediScript',
	#superclass : 'Object',
	#traits : 'TMediNamespace',
	#classTraits : 'TMediNamespace classTrait',
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'examples' }
MediScript class >> exampleScheduler [

	<script: 'self exampleScheduler inspect'>
	^ self with: [ :m |
			  | n start end program schedule |
			  n := 4.
			  m
				  channel: { #start. #end };
				  process: { #Program. #Schedule. #System }.
			  m
				  process: #Program def: [ :pid | start ~ { pid } -> (end ~ { pid }) -> (program ~ { pid }) ];
				  process: #Schedule def: [ :pid | start ~ { pid } -> (schedule ~ { (pid \\ n + 1) }) ];
				  process: #System
				  def: program ~ { 1 } // (program ~ { 2 }) // (program ~ { 3 }) // (program ~ { 4 }) < { #start } > (schedule ~ { 1 }) ]
]

{ #category : 'examples' }
MediScript class >> exampleScheduler: n [

	<script: '(self exampleScheduler: 2) inspect'>
	^ self with: [ :m |
			  | start end program schedule |
			  m
				  channel: { #start. #end };
				  process: { #Program. #Schedule. #System }.
			  m
				  process: #Program def: [ :pid | start ~ { pid } -> (end ~ { pid }) -> (program ~ { pid }) ];
				  process: #Schedule def: [ :pid | start ~ { pid } -> (schedule ~ { (pid \\ n + 1) }) ];
				  process: #System
				  def: ((1 to: n) inject: m stop into: [ :concurrent :i | concurrent // (program ~ { i }) ]) < { #start } > (schedule ~ { 1 }) ]
]

{ #category : 'building' }
MediScript class >> with: aBlock [

	| script |
	script := self new.
	aBlock value: script.
	^ script
]

{ #category : 'DSL' }
MediScript >> channel: aSymbolOrArray [

	| events sender temporaryVariableNames |
	events := aSymbolOrArray isString
		          ifTrue: [ { aSymbolOrArray asSymbol } ]
		          ifFalse: [ aSymbolOrArray asArray ].
	sender := thisContext sender.
	temporaryVariableNames := sender ifNotNil: #temporaryVariableNames ifNil: [ #(  ) ].
	events do: [ :symbol |
			| tmp |
			(channels includes: symbol) ifTrue: [ ^ self duplicatedEventDeclarationError: aSymbolOrArray ].
			channels add: symbol.
			tmp := symbol uncapitalized.
			(temporaryVariableNames includes: tmp) ifTrue: [ sender tempNamed: tmp put: (self e: symbol) ] ]
]

{ #category : 'signalling' }
MediScript >> duplicatedChannelDeclarationError: aSymbol [

	^ self error: 'Channel name ' , aSymbol storeString , ' is already declared.'
]

{ #category : 'signalling' }
MediScript >> duplicatedEventDeclarationError: aSymbol [

	^ self error: 'Event name ' , aSymbol storeString , ' is already declared.'
]

{ #category : 'signalling' }
MediScript >> duplicatedProcessDefinitionError: aSymbol [

	^ self error: 'Process name ' , aSymbol storeString , ' is already defined.'
]

{ #category : 'DSL' }
MediScript >> event: aSymbolOrArray [

	| events sender temporaryVariableNames |
	events := aSymbolOrArray isString
		          ifTrue: [ { aSymbolOrArray asSymbol } ]
		          ifFalse: [ aSymbolOrArray asArray ].
	sender := thisContext sender.
	temporaryVariableNames := sender ifNotNil: #temporaryVariableNames ifNil: [ #(  ) ].
	events do: [ :symbol |
			| tmp |
			(channels includes: symbol) ifTrue: [ ^ self duplicatedEventDeclarationError: aSymbolOrArray ].
			channels add: symbol.
			tmp := symbol uncapitalized.
			(temporaryVariableNames includes: tmp) ifTrue: [ sender tempNamed: tmp put: (self e: symbol) ] ]
]

{ #category : 'initialization' }
MediScript >> initialize [

	super initialize.
	self initializeNamespace
]

{ #category : 'user interface' }
MediScript >> openWithRoassal: aMediProcess [

	^ (MediLTSRoassalBuilder new
		   lts: (self ltsFrom: aMediProcess);
		   build)
		  zoomToFit;
		  inspect
]

{ #category : 'DSL' }
MediScript >> process: aSymbolOrArray [

	| processNames sender temporaryVariableNames |
	processNames := aSymbolOrArray isString
		          ifTrue: [ { aSymbolOrArray asSymbol } ]
		          ifFalse: [ aSymbolOrArray asArray ].
	sender := thisContext sender.
	temporaryVariableNames := sender ifNotNil: #temporaryVariableNames ifNil: [ #(  ) ].
	processNames do: [ :symbol |
			| tmp |
			tmp := symbol uncapitalized.
			(temporaryVariableNames includes: tmp) ifTrue: [ sender tempNamed: tmp put: (self p: symbol) ] ]
]

{ #category : 'DSL' }
MediScript >> process: aSymbol def: aMediProcessOrBlock [

	| name sender tmp |
	name := aSymbol asSymbol.
	tmp := name uncapitalized.
	sender := thisContext sender.
	sender ifNotNil: [ (sender temporaryVariableNames includes: tmp) ifTrue: [ sender tempNamed: tmp put: (self p: name) ] ].
	^ processes at: name ifPresent: [ self duplicatedProcessDefinitionError: name ] ifAbsentPut: [ aMediProcessOrBlock ]
]
