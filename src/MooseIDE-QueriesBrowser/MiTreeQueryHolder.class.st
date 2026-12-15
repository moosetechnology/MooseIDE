"
I am a class that holds the information of the tree of a query. Tree means all the sequence of a query and all of its children (and the children of its children...) and the index of where the query has to be inserted.

I am used to help the sorting of the queries.
"
Class {
	#name : 'MiTreeQueryHolder',
	#superclass : 'Object',
	#instVars : [
		'tree',
		'index'
	],
	#category : 'MooseIDE-QueriesBrowser-Commands',
	#package : 'MooseIDE-QueriesBrowser',
	#tag : 'Commands'
}

{ #category : 'instance creation' }
MiTreeQueryHolder class >> tree: aCollection index: anIndex [

	^ self new
		tree: aCollection;
		index: anIndex;
		yourself
]

{ #category : 'adding' }
MiTreeQueryHolder >> addQuery: aQuery [

	^ tree add: aQuery
]

{ #category : 'accessing' }
MiTreeQueryHolder >> index [

	^ index
]

{ #category : 'accessing' }
MiTreeQueryHolder >> index: anObject [

	index := anObject
]

{ #category : 'accessing' }
MiTreeQueryHolder >> tree [

	^ tree
]

{ #category : 'accessing' }
MiTreeQueryHolder >> tree: anObject [

	tree := anObject
]
