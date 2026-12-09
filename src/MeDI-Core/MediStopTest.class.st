Class {
	#name : 'MediStopTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediStopTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'tests' }
MediStopTest >> testAcceptableEventsDo [

	| stop e1 |
	stop := m stop.
	e1 := m e: #e1.
	self assert: (Array streamContents: [ :stream | stop acceptableEventsDo: [ :e | stream nextPut: e ] ]) equals: {  }
]

{ #category : 'running' }
MediStopTest >> testAcceptsEvent [

	| stop e1 |
	stop := m stop.
	e1 := m e: #e1.
	self deny: (stop acceptsEvent: e1)
]
