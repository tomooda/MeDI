Class {
	#name : 'MediEvent',
	#superclass : 'MediAbstractEvent',
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediEvent class >> channel: aSymbol [

	^ self new
		  channel: aSymbol asSymbol;
		  yourself
]

{ #category : 'DSL' }
MediEvent >> ! aBlock [

	^ MediOutputEvent channel: channel fields: fields output: aBlock
]

{ #category : 'DSL' }
MediEvent >> -> aMediProcess [

	^ MediPrefix event: self process: aMediProcess
]

{ #category : 'DSL' }
MediEvent >> ? aBlock [

	^ MediInputPrefix event: (MediInputEvent channel: channel fields: fields) block: aBlock
]

{ #category : 'testing' }
MediEvent >> matches: aMediAbstractEvent [

	^ self = aMediAbstractEvent
]

{ #category : 'DSL' }
MediEvent >> ~ anArray [

	^ self shallowCopy fields: anArray
]
