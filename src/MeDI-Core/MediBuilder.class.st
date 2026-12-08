Class {
	#name : 'MediBuilder',
	#superclass : 'Object',
	#instVars : [
		'processes'
	],
	#category : 'MeDI-Core-Builder',
	#package : 'MeDI-Core',
	#tag : 'Builder'
}

{ #category : 'initialization' }
MediBuilder >> initialize [

	super initialize.
	processes := Dictionary new
]
