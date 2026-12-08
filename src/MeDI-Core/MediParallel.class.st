Class {
	#name : 'MediParallel',
	#superclass : 'MediProcess',
	#instVars : [
		'eventSet',
		'processes'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'accessing' }
MediParallel >> eventSet [

	^ eventSet
]

{ #category : 'accessing' }
MediParallel >> eventSet: aMediEventSet [

	eventSet := aMediEventSet
]

{ #category : 'testing' }
MediParallel >> needsParenthesis [

	^ true
]

{ #category : 'accessing' }
MediParallel >> processes [

	^ processes
]

{ #category : 'accessing' }
MediParallel >> processes: anArrayOfMediProcess [

	processes := anArrayOfMediProcess
]
