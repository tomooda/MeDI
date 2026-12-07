Class {
	#name : 'MediParallel',
	#superclass : 'MediProcess',
	#instVars : [
		'eventSet',
		'processes'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediParallel >> eventSet [

	^ eventSet
]

{ #category : 'accessing' }
MediParallel >> eventSet: aMediEventSet [

	eventSet := aMediEventSet
]

{ #category : 'accessing' }
MediParallel >> processes [

	^ processes
]

{ #category : 'accessing' }
MediParallel >> processes: anArrayOfMediProcess [

	processes := anArrayOfMediProcess
]
