Class {
	#name : 'MediParameterTest',
	#superclass : 'TestCase',
	#instVars : [
		'x'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediParameterTest >> setUp [

	x := MediParameter identifier: #x
]

{ #category : 'running' }
MediParameterTest >> testIfMediParameterOtherwise [

	self assert: (x ifMediParameter: [ :symbol | symbol ] otherwise: [ :obj | nil ]) equals: #x.
	self assert: (1 ifMediParameter: [ :symbol | nil ] otherwise: [ :obj | obj + 1 ]) equals: 2
]
