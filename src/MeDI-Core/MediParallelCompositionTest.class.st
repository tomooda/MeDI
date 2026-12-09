Class {
	#name : 'MediParallelCompositionTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediParallelCompositionTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'running' }
MediParallelCompositionTest >> testAcceptableEventsDo [

	| e1 e2 e3 e4 stop |
	e1 := m e: #e1.
	e2 := m e: #e2.
	e3 := m e: #e3.
	e4 := m e: #e4.
	stop := m stop.
	self
		assert: (Array streamContents: [ :stream | e1 -> stop // (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ])
		equals: {
				e1.
				e2 }.
	self
		assert: (Array streamContents: [ :stream | e1 -> stop // (e1 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e1 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e1 } > (e1 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e1 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e3 } > (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: {
				e1.
				e2 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e1 } > (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e2 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e2 } > (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e1 } asSet
]

{ #category : 'running' }
MediParallelCompositionTest >> testAcceptsEvent [

	| e1 e2 e3 e4 stop |
	e1 := m e: #e1.
	e2 := m e: #e2.
	e3 := m e: #e3.
	e4 := m e: #e4.
	stop := m stop.
	self deny: (e1 -> stop // (e2 -> stop) acceptsEvent: e3).
	self assert: (e1 -> stop // (e2 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop // (e2 -> stop) acceptsEvent: e2).
	self assert: (e1 -> stop // (e1 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop < { #e1 } > (e1 -> stop) acceptsEvent: e1).
	self deny: (e1 -> stop < { #e1 } > (e2 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop < { #e1 } > (e2 -> stop) acceptsEvent: e2).
	self assert: (e1 -> stop < { #e3 } > (e2 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop < { #e3 } > (e2 -> stop) acceptsEvent: e2)
]
