Object subclass: Piece [
	|color x y|

	init: aColor[
		color := aColor
	]

	setX: aX setY: aY [
		x := aX.
		y := aY
	]

	getX [
		^x
	]

	getY [
		^y
	]

	symbol [
		^Nil
	]

	shortcut [
	         |val|
	          val := color, self symbol.
	          ^val
	]

	color [
	       ^color
	]

	targetIsOutOfBounds: x Y: y [
		|oob|
		oob := x > 8 or: [y > 8].
		^oob
	]

	isPathClearFrom: fromCoords to: toCoords [
		^true
	]

        validMove: field withFromCoords: fromCoords withToCoords: toCoords [
		^true
	]
]

Piece subclass: Pawn [
	|moves|

	symbol [
		^'P'
	]

        validMove: field withFromCoords: fromCoords withToCoords: toCoords [
		| fx fy tx ty targetPos isWForwardMove isDoubleWForwardMove isDoubleBForwardMove isBForwardMove isHittingBlack isHittingWhite|
		fx := fromCoords getX.
	      	fy := fromCoords getY.
	      	tx := toCoords getX.
	      	ty := toCoords getY.

		(super targetIsOutOfBounds: tx Y: ty)
			ifTrue: [ 
				Transcript show: 'Target field is out of Bounds err'.
				^false
			].	

		targetPos := field atCoords: toCoords.

		(self color = 'W' )
			ifTrue: [
                                 isWForwardMove := (fy - 1) = ty and: [(fx = tx) and: [targetPos = Nil]].

                                 isDoubleWForwardMove := (moves isNil) and: [(fy - 2) = ty and: [(fx = tx) and: [targetPos = Nil]]].
				 isHittingBlack := (fy - 1) = ty and: [
					((fx - 1 = tx) or: [fx + 1 = tx]) and: [
					targetPos ~= Nil and: [targetPos color = 'B']]
				 ].

				 (isWForwardMove or: [isDoubleWForwardMove or: [isHittingBlack]])
					ifTrue: [
						moves := true.
						^true
					]
			].

		(self color = 'B' )
			ifTrue: [
                                 isBForwardMove := (fy + 1) = ty and: [(fx = tx) and: [targetPos = Nil]].

                                 isDoubleBForwardMove := (moves isNil) and: [(fy + 2) = ty and: [(fx = tx) and: [targetPos = Nil]]].
				 isHittingWhite := (fy + 1) = ty and: [
					((fx - 1 = tx) or: [fx + 1 = tx]) and: [
					targetPos ~= Nil and: [targetPos color = 'W']]
				 ].

				 (isBForwardMove or: [isDoubleBForwardMove or: [isHittingWhite]])
					ifTrue: [
						moves := true.
						^true
					]
			].


		^false
	]
]

Piece subclass: Rook [
	symbol [
	      ^'R'.
	]

	isPathClearFrom: field from: fromCoords to: toCoords [
	    | fx fy tx ty stepX stepY x y coords |

	    fx := fromCoords getX.  fy := fromCoords getY.  tx := toCoords getX.  ty := toCoords getY.

	    "We are calculating the steps, if theres not step in X direction the stepX is 0"
	    stepX := (tx = fx)
		ifTrue: [0]
		ifFalse: [tx > fx ifTrue: [1] ifFalse: [-1]].

	    stepY := (ty = fy)
		ifTrue: [0]
		ifFalse: [ty > fy ifTrue: [1] ifFalse: [-1]].

	    x := fx + stepX.
	    y := fy + stepY.

	    "We are stepping through the path here, if we encounter a NotNil field on other path, the move is invalid"
	    [(x = tx) and: [y = ty]] 
	      whileFalse: [
		coords := Coords new.
		coords init: x withY: y.

		(field atCoords: coords) ~= Nil
		    ifTrue: [^false].

		x := x + stepX.
		y := y + stepY.
	    ].

	    ^true
	]

        validMove: field withFromCoords: fromCoords withToCoords: toCoords [
		| fx fy tx ty targetPos isWForwardMove isBForwardMove isHittingBlack isHittingWhite|
		fx := fromCoords getX.
	      	fy := fromCoords getY.
	      	tx := toCoords getX.
	      	ty := toCoords getY.

		(super targetIsOutOfBounds: tx Y: ty)
			ifTrue: [ 
				Transcript show: 'Target field is out of Bounds'.
				^false
			].	

		targetPos := field atCoords: toCoords.

		((fx = tx) or: [fy = ty])
		    ifFalse: [^false].

		(targetPos ~= Nil and: [targetPos color = self color])
		    ifTrue: [^false].

		(self isPathClearFrom: field from: fromCoords to: toCoords)
		    ifFalse: [^false].
		^true
			]
	]

Piece subclass: Bishop [
	symbol [
	      ^'B'.
	]

	isPathClearFrom: field from: fromCoords to: toCoords [
	    | fx fy tx ty stepX stepY x y coords |

	    fx := fromCoords getX.  fy := fromCoords getY.  tx := toCoords getX.  ty := toCoords getY.

	    "We are calculating the steps, if theres not step in X direction the stepX is 0"
	    stepX := tx = fx
		ifTrue: [0]
		ifFalse: [tx > fx ifTrue: [1] ifFalse: [-1]].

	    stepY := ty = fy
		ifTrue: [0]
		ifFalse: [ty > fy ifTrue: [1] ifFalse: [-1]].

	    x := fx + stepX.
	    y := fy + stepY.

	    "We are stepping through the path here, if we encounter a NotNil field on other path, the move is invalid"
	    [(x = tx) and: [y = ty]] 
	      whileFalse: [
		coords := Coords new.
		coords init: x withY: y.

		(field atCoords: coords) ~= Nil
		    ifTrue: [^false].

		x := x + stepX.
		y := y + stepY.
	    ].

	    ^true
	]

        validMove: field withFromCoords: fromCoords withToCoords: toCoords [
		| fx fy tx ty targetPos isWForwardMove isBForwardMove isHittingBlack isHittingWhite|
		fx := fromCoords getX.  
		fy := fromCoords getY.  
		tx := toCoords getX.  
		ty := toCoords getY.

		(super targetIsOutOfBounds: tx Y: ty)
			ifTrue: [ 
				Transcript show: 'Target field is out of Bounds'.
				^false
			].	


		targetPos := field atCoords: toCoords.

		"Condition for diagonal move"
		((fx - tx) abs = (fy - ty) abs)
		    ifFalse: [^false].

		(targetPos ~= Nil  and: [targetPos color = self color])
		    ifTrue: [^false].

		(self isPathClearFrom: field from: fromCoords to: toCoords)
		    ifFalse: [^false].
		           ^true
		]
	]

Piece subclass: King [
	symbol [
	      ^'G'.
	]

        validMove: field withFromCoords: fromCoords withToCoords: toCoords [
            | fx fy tx ty targetPos |

	    fx := fromCoords getX.
	    fy := fromCoords getY.
	    tx := toCoords getX.
	    ty := toCoords getY.

	    (super targetIsOutOfBounds: tx Y: ty)
		ifTrue: [ 
			Transcript show: 'Target field is out of Bounds'.
			^false
		].	

	    targetPos := field atCoords: toCoords.

	    (targetPos ~= Nil and: [targetPos color = self color])
		ifTrue: [^false].

	    (((fx - tx) abs <= 1) and: [ ((fy - ty) abs <= 1) ])
         	ifFalse: [^false].

	    ((fx = tx) and: [fy = ty])
		ifTrue: [^false].

	    ^true
	    ]
]

Piece subclass: Queen [
	symbol [
	      ^'Q'.
	]
	isPathClearFrom: field from: fromCoords to: toCoords [
	    | fx fy tx ty stepX stepY x y coords |

	    fx := fromCoords getX.  
	    fy := fromCoords getY.  
	    tx := toCoords getX.  
	    ty := toCoords getY.

	    "We are calculating the steps, if theres not step in X direction the stepX is 0"
	    stepX := (tx = fx)
		ifTrue: [0]
		ifFalse: [tx > fx ifTrue: [1] ifFalse: [-1]].

	    stepY := (ty = fy)
		ifTrue: [0]
		ifFalse: [ty > fy ifTrue: [1] ifFalse: [-1]].

	    x := fx + stepX.
	    y := fy + stepY.

	    "We are stepping through the path here, if we encounter a NotNil field on other path, the move is invalid"
	    [(x = tx) and: [y = ty]] 
	      whileFalse: [
		coords := Coords new.
		coords init: x withY: y.

		(field atCoords: coords) ~= Nil
		    ifTrue: [^false].

		x := x + stepX.
		y := y + stepY.
	    ].

	    ^true
	]

        validMove: field withFromCoords: fromCoords withToCoords: toCoords [
            | fx fy tx ty targetPos |

	    fx := fromCoords getX.
	    fy := fromCoords getY.
	    tx := toCoords getX.
	    ty := toCoords getY.

	    (super targetIsOutOfBounds: tx Y: ty)
		ifTrue: [ 
			Transcript show: 'Target field is out of Bounds'; nl.
			^false
		].	

	    targetPos := field atCoords: toCoords.

	    (targetPos ~= Nil and: [targetPos color = self color])
		ifTrue: [^false].

	    ((fx = tx) and: [fy = ty])
		ifTrue: [^false].

	    "Is moving diagonal, horizontal or vertically"
	    (((fx - tx) abs = (fy - ty) abs) or: [(fx = tx) or: [fy = ty]])
		    ifFalse: [^false].

	    (self isPathClearFrom: field from: fromCoords to: toCoords)
		    ifFalse: [^false].

	    ^true
	    ]
]

Piece subclass: Knight [
	symbol [
	      ^'K'.
	]
        validMove: field withFromCoords: fromCoords withToCoords: toCoords [
            | fx fy tx ty targetPos dy dx |

	    fx := fromCoords getX.
	    fy := fromCoords getY.
	    tx := toCoords getX.
	    ty := toCoords getY.

	    (super targetIsOutOfBounds: tx Y: ty)
		ifTrue: [ 
			Transcript show: 'Target field is out of Bounds'; nl.
			^false
		].	

	    targetPos := field atCoords: toCoords.

	    (targetPos ~= Nil and: [targetPos color = self color])
		ifTrue: [^false].

	    ((fx = tx) and: [fy = ty])
		ifTrue: [^false].

	    dx := (tx - fx) abs.
	    dy := (ty - fy) abs.

	    (((dx = 2) and: [dy = 1]) or: [((dx = 1) and: [dy = 2])])
                ifFalse: [^false].

	    ^true
	    ]
]

Object subclass: Coords [
      |x y|

      init: aX withY: aY [
		 x := aX.
		 y := aY.
      ]

      getX [
	      ^x
      ]

      getY [
	      ^y
      ]
]

Object subclass: Player [
      |color chessField|

      init: aColor field: aChessField [
	      color := aColor.
	      chessField := aChessField
      ]

      get: coords [
	    | piece fx fy |
	    fx := coords x.
	    fy := coords y.
	    piece := chessField atX: fx atY: fy.
	    ^piece
      ]

      move: fromCoords withToCoords: toCoords [
	    | movingPiece fx fy tx ty|
	    fx := fromCoords getX.
	    fy := fromCoords getY.

	    tx := toCoords getX.
	    ty := toCoords getY.


	    (fx > 8 or: [fy > 8])
	        ifTrue: [
		    Transcript show: 'Moving piece is out of bounds'; cr.
		    ^Nil
		].

	    movingPiece := chessField atCoords: fromCoords.

            (movingPiece = Nil) 
	        ifTrue: [
		    Transcript show: 'Invalid move. Piece: Nil'; cr.
		    ^Nil
		].
	    (movingPiece color ~= color)
		ifTrue: [
		    Transcript show: 'Invalid move. Piece: ', movingPiece shortcut printString; cr.
		    ^Nil
		].
	    (movingPiece validMove: chessField withFromCoords: fromCoords withToCoords: toCoords)
		ifFalse: [
		    Transcript show: 'This move is not allowed. Piece: ', movingPiece shortcut printString; cr.
		    ^Nil
		].

	    chessField atX: tx atY: ty put: movingPiece.
	    chessField atX: fx atY: fy put: Nil.

            (chessField kingIsInCheck: (self color))
	       	ifTrue: [
			Transcript show: 'Invalid move. You are still in check!';nl.
			chessField atX: fx atY: fy put: movingPiece.
			chessField atX: tx atY: ty put: Nil.
			^Nil
	    ].

	    ^movingPiece
      ]

      color [
	^color
      ]
]

Object subclass: ChessField [
       |field|
       init [
	     field := Array new: 8.
	     1 to: 8 do: [:i | field at: i put: (Array new: 8).].
	     self initPieces.
       ]

       atCoords: coords [
           |col|
           col := field at: coords getY.
	   ^col at: coords getX.
       ]

       atX: x atY: y put: val[
           |col|
           col := field at: y.
	   col at: x put: val.
	   (val ~= Nil) 
	       ifTrue: [
		   val setX: x setY: y.
	       ].
	   ^col at: x.
       ]

       atX: x atY: y[
           |col|
           col := field at: y.
	   ^col at: x.
       ]

       field [
	       ^field
       ]

       initPieces [
	       |p|
	     1 to: 8 do: [:i | 
		     p := Pawn new.
		     p init: 'B'.
		     self atX: i atY: 2 put: p
	     ].

	     1 to: 8 do: [:i | 
		     p := Pawn new.
		     p init: 'W'.
		     self atX: i atY: 7 put: p
	     ].

	     p := Rook new.
	     p init: 'W'.
	     self atX: 8 atY: 8 put: p.

	     p := Rook new.
	     p init: 'W'.
	     self atX: 1 atY: 8 put: p.

	     p := Rook new.
	     p init: 'B'.
	     self atX: 1 atY: 1 put: p.

	     p := Rook new.
	     p init: 'B'.
	     self atX: 8 atY: 1 put: p.

	     p := Knight new.
	     p init: 'B'.
	     self atX: 2 atY: 1 put: p.

	     p := Knight new.
	     p init: 'B'.
	     self atX: 7 atY: 1 put: p.

	     p := Bishop new.
	     p init: 'B'.
	     self atX: 3 atY: 1 put: p.

	     p := Bishop new.
	     p init: 'B'.
	     self atX: 6 atY: 1 put: p.

	     p := King new.
	     p init: 'B'.
	     self atX: 5 atY: 1 put: p.

	     p := Queen new.
	     p init: 'B'.
	     self atX: 4 atY: 1 put: p.

	     p := Knight new.
	     p init: 'W'.
	     self atX: 2 atY: 8 put: p.

	     p := Knight new.
	     p init: 'W'.
	     self atX: 7 atY: 8 put: p.

	     p := Bishop new.
	     p init: 'W'.
	     self atX: 3 atY: 8 put: p.

	     p := Bishop new.
	     p init: 'W'.
	     self atX: 6 atY: 8 put: p.

	     p := King new.
	     p init: 'W'.
	     self atX: 5 atY: 8 put: p.

	     p := Queen new.
	     p init: 'W'.
	     self atX: 4 atY: 8 put: p
       ]
 
       kingIsInCheck: color [
	       |isCheck piece king flatBoard whiteKing tx ty toCoords fromCoords opColor|
		flatBoard := OrderedCollection new.
		1 to: 8 do: [:row |
		    flatBoard addAll: (self field at: row).
		].
		whiteKing := flatBoard detect: [:el |
		          (el ~= Nil and: [(el color) = color and: [(el symbol) = 'G']])
		] ifNone: [nil].

		tx := whiteKing getX.
		ty := whiteKing getY.

		toCoords := Coords new.
		toCoords := toCoords init: tx withY: ty.
		(color == 'W')
		      ifTrue: [ opColor := 'B']
		      ifFalse: [ opColor := 'W'].

		flatBoard := flatBoard select: [:el | (el ~= Nil and: [(el color) = opColor])].

		flatBoard := flatBoard select: [:el |
		           fromCoords := Coords new.
		           fromCoords := fromCoords init: (el getX) withY: (el getY).
		           el validMove: self withFromCoords: fromCoords withToCoords: toCoords

		].
		isCheck := flatBoard notEmpty.
		^isCheck
       ]

       print [
	       |f j|
	       j := 1.
	       Transcript show: '';nl.
	       Transcript show: '  1  2  3  4  5  6  7  8';nl.
	       1 to: field size do: 
	         [:i | (field at:i) doWithIndex: [:piece :index | 
	          	(index == 1)
	          	  ifTrue: [
				  Transcript show: j asString. 
				  Transcript show: ' '.
				  j := j + 1].
	          	f := (piece = Nil) 
	          	  ifFalse: [piece shortcut]
	          	  ifTrue: ['__'].
	          	Transcript show: f.
			Transcript show: ' '.
	            ].
	          	Transcript show: ''; cr.
	         ].
       ]
]

