Class {
	#name : 'MediExternalChoice',
	#superclass : 'MediProcess',
	#instVars : [
		'processes'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediExternalChoice class >> with: aMediProcess with: anotherMediProcess [

	^ self new processes: (Array streamContents: [ :stream |
				   aMediProcess class = self
					   ifTrue: [ stream nextPutAll: aMediProcess processes ]
					   ifFalse: [ stream nextPut: aMediProcess ].
				   anotherMediProcess class = self
					   ifTrue: [ stream nextPutAll: anotherMediProcess processes ]
					   ifFalse: [ stream nextPut: anotherMediProcess ] ])
]

{ #category : 'testing' }
MediExternalChoice >> isMediExternalChoice [

	^ true
]

{ #category : 'testing' }
MediExternalChoice >> needsParenthesis [

	^ true
]

{ #category : 'printing' }
MediExternalChoice >> printOn: aStream [

	processes
		do: [ :process |
				process needsParenthesis ifTrue: [ aStream nextPut: $( ].
				process printOn: aStream.
				process needsParenthesis ifTrue: [ aStream nextPut: $) ] ]
		separatedBy: [ aStream nextPutAll: ' | ' ]
]

{ #category : 'accessing' }
MediExternalChoice >> processes [

	^ processes
]

{ #category : 'accessing' }
MediExternalChoice >> processes: anArrayOfMediProcess [

	processes := anArrayOfMediProcess
]
