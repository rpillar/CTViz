initialization
initialize

	| dfData |

	super initialize.
	
	self dataframe: CTDataFrame new.
	self delimiter: $,.
	self factors: 'N'.
	
	Teapot stopAll.
	self teapot: ( Teapot configure: { #defaultOutput -> #json. #port -> 8088. #debugMode -> true } ).
	
	"Allow CORs ....."
	self teapot after: '/*' -> [ :req :res | 
   		res headers at: 'Access-Control-Allow-Origin' put: 'http://localhost:8080'.
	].
	self teapot
		GET: '/jsondata' -> [ :req | #(1 2 3 4 5 6 7) ];
		GET: '/jsondata/<field>' -> [ :req | 
			dfData := ( self dataframe selectAllValuesForField: ( req at: #field ) ).
			TeaResponse ok
				body: dfData asJson. 
		];
		GET: '/factorsdata/<field>' -> [ :req | 
			( self dataframe dataset at: 1 ) at: ( req at: #field ) 
				ifPresent: [  
					dfData := ( ( self dataframe selectAll ) groupBy: ( req at: #field ) ).
					TeaResponse ok 		
						body: ( dfData groupset keys asSet ) asJson, ',', #( 1 2 3 4 5 ).
					]
				ifAbsent: [
					TeaResponse code: 400.
				].
		];
  		start.	