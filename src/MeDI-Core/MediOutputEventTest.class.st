Class {
	#name : 'MediOutputEventTest',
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
MediOutputEventTest >> setUp [

	m := MediAstBuilder new.
	e := (m e: #e) ! { 1 }
]

{ #category : 'running' }
MediOutputEventTest >> testEquality [

	self assert: e equals: (m e: #e) ! { 1 }.
	self deny: e equals: (m e: #e).
	self deny: e equals: (m e: #e1) ! { 2 }
]

{ #category : 'tests' }
MediOutputEventTest >> testFields [

	self assert: e fields isNil.
	self assert: ((m e: #e) ~ { 1.2. 3 } ! { 4 }) fields equals: { 1.2. 3 }
]

{ #category : 'running' }
MediOutputEventTest >> testHash [

	self assert: e hash equals: ((m e: #e) ! { 1 }) hash
]

{ #category : 'running' }
MediOutputEventTest >> testMatches [

	self deny: (e matches: e).
	self assert: (e matches: ((m e: #e) ? [ :x | m skip ]) event)
]

{ #category : 'tests' }
MediOutputEventTest >> testPrefix [

	| prefix1 prefix2 |
	prefix1 := e -> MediStop current.
	self assert: prefix1 event identicalTo: e.
	self assert: prefix1 process identicalTo: MediStop current.
	prefix2 := e -> e -> MediStop current.
	self assert: prefix2 event identicalTo: e.
	self assert: prefix2 process event identicalTo: e.
	self assert: prefix2 process process identicalTo: MediStop current
]
