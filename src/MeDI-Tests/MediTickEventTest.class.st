Class {
	#name : 'MediTickEventTest',
	#superclass : 'TestCase',
	#instVars : [
		'm',
		'tick'
	],
	#category : 'MeDI-Tests',
	#package : 'MeDI-Tests'
}

{ #category : 'running' }
MediTickEventTest >> setUp [

	m := MediScript new.
	tick := m tick
]

{ #category : 'tests' }
MediTickEventTest >> testIsTick [

	self assert: tick isTick.
	self deny: (m e: #e1) isTick.
	self deny: m tau isTick
]

{ #category : 'tests' }
MediTickEventTest >> testMatches [

	self assert: (tick matches: tick).
	self deny: (tick matches: (m e: #e1)).
	self deny: (tick matches: m tau)
]

{ #category : 'tests' }
MediTickEventTest >> testPrefix [

	self should: [ tick -> (m p: #P) ] raise: Error
]

{ #category : 'tests' }
MediTickEventTest >> testPrintOn [

	self shouldnt: [ tick printString ] raise: Error
]
