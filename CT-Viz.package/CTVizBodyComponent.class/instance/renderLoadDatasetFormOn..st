rendering
renderLoadDatasetFormOn: html

	| fileSettingsComponent validateMessage |
	
	fileSettingsComponent := CTVizBodyFileSettingsComponent new.
		
	html div 
		class: 'col s12 messageComponent';
		with: [
			html render: self messageComponent.
		].
	html form 
		multipart;
		class: 'row row-cols-lg-auto g-3 align-items-center';
		with: [
			html div 
				class: 'col-s8';
				with: [ 
					html label
						class: 'visually-hidden';
						attributeAt: 'for' put: 'inlineFormInputGroupFileName';
						with: 'FileName'.
					html div 
						class: 'input-group input-group-lg';
						style: 'margin-left:20px;';
						with: [
							html textInput
								id: 'inlineFormInputGroupFileName';
								class: 'form-control dataset-file';
								style: 'border: 3px solid lightblue;font-size:1.8rem;text-decoration:none;height:calc(2.645rem + 20px);';
								attributeAt: 'size' put: 60;
								attributeAt: 'line-height' put: '2.6'; 
								attributeAt: 'placeholder' put: 'Dataset';
								callback: [ :value | self fileName: value ].
						].
					].
				html div
					class: 'col-s4';
					with: [
						html anchor 
							class: 'settings';
							style: 'text-decoration:none;cursor:pointer;margin-left:30px;';
							"attributeAt: 'popovertarget' put: 'settings-modal';
							attributeAt: 'data-position' put: 'right';
							attributeAt: 'data-delay' put: '50';
							attributeAt: 'data-tooltip' put: 'Settings';"
							url: '#settings-modal';
							script: (
    							( html jQuery this )
      							on: 'click'
      							do: ( (
									( ( html jQuery id: 'settings-modal' ) load html: [ :r | r render: fileSettingsComponent ] )				
      							) asFunction: #(event) )
  							);	
							with: [
								html italic 
									class: 'fa-solid fa-cog fa-fw';
									style: 'font-size:3rem;color:gray;'.
							]. 
					].
							
			html div
				class: 'w-100'.
				
			html div 
				class: 'col s12';
				with: [  
					html div
						class: 'col s4';
						style: 'margin-left:20px;padding:5px 10px;';
						with: [ 
							html button 
								bePush;
								id: 'load-file';
								class: 'btn btn-primary btn-lg'; 
								style: 'height: 60px;';
								onClick: ( ( html jQuery ajax )
									serializeForm;
									script: [ :s |
										validateMessage := self validateFile.
										( validateMessage = '' ) ifTrue: [  
											s << ( ( s jQuery id: 'load-file' ) attributeAt: 'disabled' put: 'disabled' ).
											s << ( ( s jQuery class: 'load-file-button' ) text: 'File Loading' ).
											s << ( ( s jQuery class: 'progress' ) show ).
											s << ( ( s jQuery id: 'ctviz-body' ) load html: [ :r | self renderPageComponentOn: r ] ).
											s << ( ( s jQuery id: 'active-navbar' ) show ).
										]
										ifFalse: [  
											self messageComponent errorMessage: validateMessage.
											s << ( ( s jQuery class: 'messageComponent' ) load html: [ :r | r render: self messageComponent ] ).
										].
									]
								);
								with: [ 
									html div 
										class: 'load-file-button';
										style: 'font-size: 20px;';
										with: 'Load File'.
								].
							
							html div
								class: 'progress';
								style: 'display: none; width: 155px;';
								with: [  
									html div
										class: 'indeterminate'
								].
										
						].
				].
			
		]. 
	
	html document addLoadScript: ( ( JSStream on: '$(''#file-input'').on(''change'', function(e) { let fileName = e.target.files[0].name; $(''.dataset-file'').val(fileName); $(''#load-file'').removeAttr(''disabled''); } )' ) ).
	html document addLoadScript: ( ( JSStream on: '$(''.tooltipped'').tooltip()' ) ).