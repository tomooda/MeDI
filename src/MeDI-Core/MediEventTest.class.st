Class {
	#name : 'MediEventTest',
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
MediEventTest >> setUp [

	m := MediAstBuilder new.
	e := m e: #e
]

{ #category : 'running' }
MediEventTest >> testEquality [

	self assert: e equals: (m e: #e).
	self deny: e equals: (m e: #e1).
	self assert: e ~ { 1 } equals: (m e: #e) ~ { 1 }.
	self deny: e ~ { 1 } equals: (m e: #e) ~ { 2 }
]

{ #category : 'tests' }
MediEventTest >> testFields [

	self assert: e fields isNil.
	self assert: (e ~ { 0 }) fields equals: { 0 }.
	self assert: e fields isNil.
	self
		assert: (e ~ {
				 1.
				 #foo.
				 { 'quuux' } }) fields
		equals: {
				1.
				#foo.
				{ 'quuux' } }
]

{ #category : 'running' }
MediEventTest >> testHash [

	self assert: e hash equals: (m e: #e) hash.
	self assert: (e ~ { 1 }) hash equals: ((m e: #e) ~ { 1 }) hash
]

{ #category : 'running' }
MediEventTest >> testMatches [

	self assert: (e matches: (m e: #e)).
	self deny: (e matches: (m e: #e1)).
	self assert: (e ~ { 1 } matches: (m e: #e) ~ { 1 }).
	self deny: (e ~ { 1 } matches: (m e: #e) ~ { 2 }).
	self deny: (e matches: (m e: #e) ! { 1 })
]

{ #category : 'tests' }
MediEventTest >> testPrefix [

	| prefix1 prefix2 |
	prefix1 := e -> MediStop current.
	self assert: prefix1 event identicalTo: e.
	self assert: prefix1 process identicalTo: MediStop current.
	prefix2 := e -> e -> MediStop current.
	self assert: prefix2 event identicalTo: e.
	self assert: prefix2 process event identicalTo: e.
	self assert: prefix2 process process identicalTo: MediStop current
]
