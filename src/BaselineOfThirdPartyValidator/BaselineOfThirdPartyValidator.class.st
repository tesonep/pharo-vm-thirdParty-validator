Class {
	#name : 'BaselineOfThirdPartyValidator',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfThirdPartyValidator',
	#package : 'BaselineOfThirdPartyValidator'
}

{ #category : 'baselines' }
BaselineOfThirdPartyValidator >> baselineOfCommon: spec [

	spec for: #common do: [
		spec baseline: 'SDL3' with: [ spec repository: 'github://pharo-graphics/PharoSDL3:v0.5.0/src' ].
		spec baseline: 'Alexandrie' with: [ spec repository: 'github://pharo-graphics/Alexandrie:v2.12.0/src' ].

		spec package: 'ThirdParty-Validator' with: [ spec requires: #( 'SDL3' 'Alexandrie') ] ]
]
