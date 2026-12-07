Class {
	#name : 'MediValue',
	#superclass : 'MediExpression',
	#instVars : [
		'value'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'testing' }
MediValue >> isReducible [

	^ false
]

{ #category : 'accessing' }
MediValue >> value [

	^ value
]

{ #category : 'accessing' }
MediValue >> value: anObject [

	value := anObject
]
