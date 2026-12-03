Class {
	#name : 'WebJobWorker',
	#superclass : 'WebWorker',
	#category : 'ZnHostedPharoJS-Objects',
	#package : 'ZnHostedPharoJS',
	#tag : 'Objects'
}

{ #category : 'private' }
WebJobWorker class >> createWorker: aClass [

	^ WebJobWorkerWrapper new: aClass appJsFileName
]

{ #category : 'start-stop' }
WebJobWorker >> start [

	onmessage := [ :aMessage |
		             | job |
		             job := PhxJsonReader readFromString:
			                    aMessage data first.
		             job transferables: aMessage data second.
		             job buffers: aMessage data third.
		             job data: (self onMessage: job data).
		             console log: job.
		             self postMessage: job ]
]
