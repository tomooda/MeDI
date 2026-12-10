Class {
	#name : 'MediSkipTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediSkipTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'running' }
MediSkipTest >> testAcceptableEventsDo [

	| skip e1 |
	skip := m skip.
	e1 := m e: #e1.
	self assert: (Array streamContents: [ :stream | skip acceptableEventsDo: [ :e | stream nextPut: e ] ]) equals: { m tick }
]

{ #category : 'running' }
MediSkipTest >> testAcceptsEvent [

	| skip e1 |
	skip := m skip.
	e1 := m e: #e1.
	self deny: (skip acceptsEvent: e1)
]
