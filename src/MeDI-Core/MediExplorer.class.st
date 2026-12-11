Class {
	#name : 'MediExplorer',
	#superclass : 'Object',
	#traits : 'TMediNamespace',
	#classTraits : 'TMediNamespace classTrait',
	#instVars : [
		'agenda',
		'done'
	],
	#category : 'MeDI-Core-Engine',
	#package : 'MeDI-Core',
	#tag : 'Engine'
}

{ #category : 'api' }
MediExplorer >> addToAgenda: aMediProcess [

	agenda add: aMediProcess
]

{ #category : 'initialization' }
MediExplorer >> initialize [

	super initialize.
	self initializeNamespace.
	agenda := OrderedCollection new.
	done := Set new
]

{ #category : 'api' }
MediExplorer >> reset [

	agenda removeAll.
	done removeAll
]

{ #category : 'api' }
MediExplorer >> startWith: aMediProcess limit: aNumber do: aBlock [

	| count |
	self
		reset;
		addToAgenda: aMediProcess.
	count := 0.
	[ agenda notEmpty ] whileTrue: [
			| process |
			process := agenda removeFirst.
			(count := count + 1) < aNumber ifFalse: [ ^ self ].
			process acceptableEventsDo: [ :event |
					process afterEvent: event do: [ :redex |
							| post |
							post := redex reduceWith: self.
							aBlock value: process value: event value: post.
							(done includes: post) ifFalse: [
									done add: post.
									agenda addLast: post ] ] ] ]
]
