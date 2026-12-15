Class {
	#name : 'MediProcessExplorerTest',
	#superclass : 'TestCase',
	#traits : 'TMediNamespaceTest',
	#classTraits : 'TMediNamespaceTest classTrait',
	#instVars : [
		'stop',
		'skip',
		'tick'
	],
	#category : 'MeDI-Tests',
	#package : 'MeDI-Tests'
}

{ #category : 'initialization' }
MediProcessExplorerTest >> setUp [

	fixture := MediProcessExplorer new.
	self setUpNamespace.
	skip := fixture skip.
	stop := fixture stop.
	tick := fixture tick
]

{ #category : 'tests' }
MediProcessExplorerTest >> testStartWithLimitDo_externalChoice [

	| e1 e2 e3 e4 paths |
	e1 := fixture e: #e1.
	e2 := fixture e: #e2.
	e3 := fixture e: #e3.
	e4 := fixture e: #e4.
	paths := Dictionary new.
	self
		assert: (Array streamContents: [ :stream |
					 fixture startWith: e1 -> e2 -> stop | (e3 -> e4 -> stop) limit: 1000 do: [ :pre :event :post |
							 stream nextPut: {
									 pre.
									 event.
									 post } ] ]) asSet
		equals: {
				{
					(e1 -> e2 -> stop | (e3 -> e4 -> stop)).
					e1.
					(e2 -> stop) }.
				{
					(e1 -> e2 -> stop | (e3 -> e4 -> stop)).
					e3.
					(e4 -> stop) }.
				{
					(e2 -> stop).
					e2.
					stop }.
				{
					(e4 -> stop).
					e4.
					stop } } asSet
]

{ #category : 'tests' }
MediProcessExplorerTest >> testStartWithLimitDo_interleave [

	| e1 e2 paths |
	e1 := fixture e: #e1.
	e2 := fixture e: #e2.
	paths := Dictionary new.
	self
		assert: (Array streamContents: [ :stream |
					 fixture startWith: e1 -> stop // (e2 -> stop) limit: 1000 do: [ :pre :event :post |
							 stream nextPut: {
									 pre.
									 event.
									 post } ] ]) asSet
		equals: {
				{
					(e1 -> stop // (e2 -> stop)).
					e1.
					(e2 -> stop) }.
				{
					(e1 -> stop // (e2 -> stop)).
					e2.
					(e1 -> stop) }.
				{
					(e1 -> stop).
					e1.
					stop }.
				{
					(e2 -> stop).
					e2.
					stop } } asSet
]

{ #category : 'tests' }
MediProcessExplorerTest >> testStartWithLimitDo_prefix [

	| e1 e2 |
	e1 := fixture e: #e1.
	e2 := fixture e: #e2.
	self
		assert: (Array streamContents: [ :stream |
				 fixture startWith: e1 -> e2 -> skip limit: 1000 do: [ :pre :event :post | stream nextPut: event ] ]) asSet
		equals: {
				e1.
				e2.
				tick } asSet
]

{ #category : 'tests' }
MediProcessExplorerTest >> testStartWithLimitDo_skip [

	fixture startWith: stop limit: 1000 do: [ :pre :event :post | self fail ].
	self
		assert:
		(Array streamContents: [ :stream | fixture startWith: skip limit: 1000 do: [ :pre :event :post | stream nextPut: event ] ])
		equals: { tick }
]

{ #category : 'tests' }
MediProcessExplorerTest >> testStartWithLimitDo_stop [

	fixture startWith: stop limit: 1000 do: [ :pre :event :post | self fail ]
]

{ #category : 'tests' }
MediProcessExplorerTest >> testStartWithLimitDo_sync [

	| e1 e2 e3 e4 e5 paths |
	e1 := fixture e: #e1.
	e2 := fixture e: #e2.
	e3 := fixture e: #e3.
	e4 := fixture e: #e4.
	e5 := fixture e: #e5.
	paths := Dictionary new.
	self
		assert: (Array streamContents: [ :stream |
					 fixture startWith: e1 -> e2 -> e3 -> stop < { #e2 } > (e4 -> e2 -> e5 -> stop) limit: 1000 do: [ :pre :event :post |
							 stream nextPut: {
									 pre.
									 event.
									 post } ] ]) asSet
		equals: {
				{
					(e1 -> e2 -> e3 -> stop < { #e2 } > (e4 -> e2 -> e5 -> stop)).
					e1.
					(e2 -> e3 -> stop < { #e2 } > (e4 -> e2 -> e5 -> stop)) }.
				{
					(e1 -> e2 -> e3 -> stop < { #e2 } > (e4 -> e2 -> e5 -> stop)).
					e4.
					(e1 -> e2 -> e3 -> stop < { #e2 } > (e2 -> e5 -> stop)) }.
				{
					(e2 -> e3 -> stop < { #e2 } > (e4 -> e2 -> e5 -> stop)).
					e4.
					(e2 -> e3 -> stop < { #e2 } > (e2 -> e5 -> stop)) }.
				{
					(e1 -> e2 -> e3 -> stop < { #e2 } > (e2 -> e5 -> stop)).
					e1.
					(e2 -> e3 -> stop < { #e2 } > (e2 -> e5 -> stop)) }.
				{
					(e2 -> e3 -> stop < { #e2 } > (e2 -> e5 -> stop)).
					e2.
					(e3 -> stop < { #e2 } > (e5 -> stop)) }.
				{
					(e3 -> stop < { #e2 } > (e5 -> stop)).
					e3.
					(stop < { #e2 } > (e5 -> stop)) }.
				{
					(e3 -> stop < { #e2 } > (e5 -> stop)).
					e5.
					(e3 -> stop < { #e2 } > stop) }.
				{
					(stop < { #e2 } > (e5 -> stop)).
					e5.
					stop }.
				{
					(e3 -> stop < { #e2 } > stop).
					e3.
					stop } } asSet
]
