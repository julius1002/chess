FileStream fileIn: 'Model.st'.

|nextPlayer white black fpos|
white := Player new.
black := Player new.

field := ChessField new.
field init.

white init: 'W' field: field.
black init: 'B' field: field.

field print.

nextPlayer := white.

[true] whileTrue: [
    |x y tx ty inputStr fromCoordsStr toCoordsStr fromCoords toCoords fpos|

    Transcript show:
             (Character nl asString),
	     nextPlayer color, ' it is your turn.', (Character nl asString).

    (field kingIsInCheck: (nextPlayer color))
	       	ifTrue: [
			Transcript show: 'You are currently in check';nl.
		].

    Transcript show: 
	     'To move a figure from (x, y) to (nx, ny) first type the from-coords "x,y" and hit enter', (Character nl asString), 
	     'Type exit to quit the game';nl.
	     

    inputStr := stdin nextLine.

    (inputStr = 'exit')
    	ifTrue: [ ^Nil ].

    Transcript show: 'Now type the target coords "x,y"'; nl.

    fromCoordsStr := inputStr findTokens: ','.
    
    x := (fromCoordsStr at: 1).
    y := (fromCoordsStr at: 2).

    x := Integer readFrom: x readStream.
    y := Integer readFrom: y readStream.

    inputStr2 := stdin nextLine.

    toCoordsStr := inputStr2 findTokens: ','.

    tx := (toCoordsStr at: 1).
    ty := (toCoordsStr at: 2).

    tx := Integer readFrom: tx readStream.
    ty := Integer readFrom: ty readStream.

    fromCoords := Coords new.
    toCoords := Coords new.

    fromCoords := fromCoords init: x withY: y.
    toCoords := toCoords init: tx withY: ty.

    movedPiece := nextPlayer move: fromCoords withToCoords: toCoords.

    (movedPiece ~= Nil)
	ifTrue: [
	    nextPlayer := (nextPlayer == white)
	      ifTrue: [ black ]
	      ifFalse: [ white ].
	].

    field print.
]
