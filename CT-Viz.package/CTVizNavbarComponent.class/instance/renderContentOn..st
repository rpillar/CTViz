rendering
renderContentOn: html 

	| activeUnderline disabledUnderline |
	activeUnderline := Dictionary newFrom: { 'border-bottom' -> '3px solid lightblue' }.
	disabledUnderline := Dictionary newFrom: { 'border-bottom' -> '3px solid black' }.

	html div
		with: [ 
			html navigation
				class: 'navbar navbar-expand-lg bg-body-tertiary';
				style: 'background-color: #000';
				with: [
					html div 		
						class: 'container-fluid';
						with: [ 
							html anchor
								class: 'navbar-brand';
								style: 'font-family: Lobster; font-size: 2.5rem;';
								url: '#';
								with: 'CTViz'.
							html div
								id: 'navbarNav';
								class: 'collapse navbar-collapse';
								with: [
								html unorderedList
									id: 'active-navbar';
									class: 'navbar-nav';
									style: 'display:none';
									with: [  
										html listItem
											class: 'nav-item';
											with: [
												html anchor
													class: 'nav-link active';
													style: 'font-size: 1.5rem;';
													url: '/CTViz';
													with: [ 
														html span
															id: 'navbar-home-underline';
															style: 'border-bottom: 3px solid black;';
															with: 'Home'	
														]
											].													
										html listItem
											class: 'nav-item';
											with: [
												html anchor
													class: 'nav-link active';
													style: 'font-size: 1.5rem;';
													onClick: ( ( html jQuery ajax )
														script: [ :s |
															s << ( ( s jQuery id: 'analytics-data-container' ) hide ).
															s << ( ( s jQuery id: 'summary-data-container' ) show ). 
															s << ( ( s jQuery id: 'navbar-analytics-underline' ) css:  disabledUnderline ).
															s << ( ( s jQuery id: 'navbar-summary-underline' ) css:  activeUnderline ).
															s << ( ( s jQuery id: 'navbar-home-underline' ) css:  disabledUnderline ).
														]
													);
													with: [ 
														html span
															id: 'navbar-summary-underline';
															style: 'border-bottom: 3px solid lightblue;';
															with: 'Summary'
													]
											].	
										html listItem
											class: 'nav-item';
											with: [
												html anchor
													class: 'nav-link active';
													style: 'font-size: 1.5rem;';
													onClick: ( ( html jQuery ajax )
														script: [ :s |
															s << ( ( s jQuery id: 'summary-data-container' ) hide ).
															s << ( ( s jQuery id: 'analytics-data-container' ) show ).
															s << ( ( s jQuery id: 'navbar-analytics-underline' ) css:  activeUnderline ).
															s << ( ( s jQuery id: 'navbar-summary-underline' ) css:  disabledUnderline ).
															s << ( ( s jQuery id: 'navbar-home-underline' ) css:  disabledUnderline ).
														]
													);
													with: [
														html span
															id: 'navbar-analytics-underline';
															style: 'border-bottom: 3px solid black;';
															with: 'Analytics'
													]
											].	
										].
								].
						].
				].
		].			