Class {
	#name : 'MediInputEvent',
	#superclass : 'MediChannelEvent',
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'instance creation' }
MediInputEvent class >> channel: aSymbol fields: anArray [

	^ self new
		  channel: aSymbol;
		  fields: anArray;
		  yourself
]

{ #category : 'DSL' }
MediInputEvent >> -> aMediProcess [

	^ self doesNotUnderstand: (MessageSend selector: #'->' arguments: { aMediProcess })
]

{ #category : 'testing' }
MediInputEvent >> matches: aMediAbstractEvent [

	^ aMediAbstractEvent class = MediOutputEvent and: [
		  channel == aMediAbstractEvent channel and: [ fields = aMediAbstractEvent fields ] ]
]

{ #category : 'printing' }
MediInputEvent >> printOn: aStream [

	super printOn: aStream.
	aStream nextPut: $?
]
