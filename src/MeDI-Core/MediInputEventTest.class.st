Class {
	#name : 'MediInputEventTest',
	#superclass : 'TestCase',
	#instVars : [
		'e',
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediInputEventTest >> setUp [

	m := MediAstBuilder new.
	e := ((m e: #e) ? [ :x | x + 1 ]) event
]

{ #category : 'running' }
MediInputEventTest >> testEquality [

	self assert: e equals: e copy.
	self deny: e equals: (m e: #e).
	self deny: e equals: ((m e: #e1) ? [ :x | x + 1 ]) event
]

{ #category : 'tests' }
MediInputEventTest >> testFields [

	self assert: e fields isNil.
	self assert: ((m e: #e) ~ { 1.2. 3 } ? [ :x | x + 1 ]) event fields equals: { 1.2. 3 }
]

{ #category : 'running' }
MediInputEventTest >> testHash [

	self assert: e hash equals: e copy hash
]

{ #category : 'running' }
MediInputEventTest >> testMatches [

	self deny: (e matches: e).
	self assert: (e matches: (m e: #e) ! { 1 })
]
