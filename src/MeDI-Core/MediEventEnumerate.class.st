Class {
	#name : 'MediEventEnumerate',
	#superclass : 'MediEventSet',
	#instVars : [
		'events'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediEventEnumerate >> events [

	^ events
]

{ #category : 'accessing' }
MediEventEnumerate >> events: anArrayOfMediEvent [

	events := anArrayOfMediEvent
]
