Class {
	#name : 'MediExternalChoice',
	#superclass : 'MediProcess',
	#instVars : [
		'processes'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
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

{ #category : 'comparing' }
MediExternalChoice >> = anObject [

	^ self class = anObject class and: [ processes = anObject processes ]
]

{ #category : 'enumerating' }
MediExternalChoice >> acceptableEventsDo: aBlock [

	processes do: [ :process | process acceptableEventsDo: aBlock ]
]

{ #category : 'testing' }
MediExternalChoice >> acceptsEvent: aMediEvent [

	^ processes anySatisfy: [ :process | process acceptsEvent: aMediEvent ]
]

{ #category : 'processing' }
MediExternalChoice >> afterEvent: aMediEvent do: aBlock [

	aMediEvent isTau
		ifTrue: [
				1 to: processes size do: [ :index |
						(processes at: index) afterEvent: aMediEvent do: [ :post |
								aBlock value: (self shallowCopy processes: (processes copy
											  at: index put: post;
											  yourself)) ] ] ]
		ifFalse: [ processes do: [ :process | process afterEvent: aMediEvent do: [ :post | aBlock value: post ] ] ]
]

{ #category : 'comparing' }
MediExternalChoice >> hash [

	^ self class hash bitXor: processes hash
]

{ #category : 'testing' }
MediExternalChoice >> isRedex [

	^ processes size <= 1 or: [ processes anySatisfy: [ :process | process isStop or: [ process isRedex ] ] ]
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

{ #category : 'evaluating' }
MediExternalChoice >> reduceWith: aMediNamespace [

	processes size = 0 ifTrue: [ ^ aMediNamespace stop ].
	processes size = 1 ifTrue: [ ^ processes first reduceWith: aMediNamespace ].
	(processes anySatisfy: #isStop) ifTrue: [ ^ (self shallowCopy processes: (processes reject: #isStop)) reduceWith: aMediNamespace ].
	(processes anySatisfy: #isRedex) ifTrue: [
		^ self shallowCopy processes: (processes collect: [ :process | process reduceWith: aMediNamespace ]) ]
]
