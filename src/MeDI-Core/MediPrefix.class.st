Class {
	#name : 'MediPrefix',
	#superclass : 'MediProcess',
	#instVars : [
		'event',
		'process'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediPrefix >> event [

	^ event
]

{ #category : 'accessing' }
MediPrefix >> event: aMediEvent [

	event := aMediEvent
]

{ #category : 'accessing' }
MediPrefix >> process [

	^ process
]

{ #category : 'accessing' }
MediPrefix >> process: aMediProcess [

	process := aMediProcess
]
