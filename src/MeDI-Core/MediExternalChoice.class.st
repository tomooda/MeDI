Class {
	#name : 'MediExternalChoice',
	#superclass : 'MediProcess',
	#instVars : [
		'processes'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediExternalChoice >> processes [

	^ processes
]

{ #category : 'accessing' }
MediExternalChoice >> processes: anArrayOfMediProcess [

	processes := anArrayOfMediProcess
]
