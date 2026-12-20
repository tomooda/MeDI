"
Directed controlpoints controller based on attach point from each line.

This directed bezier uses 3 control points
"
Class {
	#name : 'MediBezierCPAPController',
	#superclass : 'RSAbstractCPAPController',
	#instVars : [
		'rate'
	],
	#category : 'MeDI-Core-Roassal',
	#package : 'MeDI-Core',
	#tag : 'Roassal'
}

{ #category : 'hooks' }
MediBezierCPAPController >> controlPointsFrom: fromPoint to: toPoint [

	| v r theta midPoint |
	v := toPoint - fromPoint.
	r := v r.
	theta := v theta.
	midPoint := (fromPoint + toPoint) * 0.5 + (Point r: r * rate theta: theta + (Float pi * 0.5)).
	^ {
		  fromPoint.
		  midPoint.
		  toPoint }
]

{ #category : 'defaults' }
MediBezierCPAPController >> defaultRate [

	^ 0.1
]

{ #category : 'initialization' }
MediBezierCPAPController >> initialize [

	super initialize.
	rate := self defaultRate
]
