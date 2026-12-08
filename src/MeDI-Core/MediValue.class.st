Class {
	#name : 'MediValue',
	#superclass : 'MediExpression',
	#instVars : [
		'value'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediValue class >> on: anObject [

	^ self new
		  value: anObject;
		  yourself
]

{ #category : 'testing' }
MediValue >> isReducible [

	^ false
]

{ #category : 'printing' }
MediValue >> printOn: aStream [

	value printOn: aStream
]

{ #category : 'accessing' }
MediValue >> value [

	^ value
]

{ #category : 'accessing' }
MediValue >> value: anObject [

	value := anObject
]
