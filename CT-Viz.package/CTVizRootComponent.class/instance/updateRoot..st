updating
updateRoot: anHtmlRoot
	super updateRoot: anHtmlRoot.
	anHtmlRoot stylesheet
		url: 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css'.
	anHtmlRoot stylesheet
		url: 'https://fonts.googleapis.com/css?family=Roboto'.
	anHtmlRoot stylesheet
		url: 'https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/9.3.0/mdb.min.css'.
	anHtmlRoot stylesheet
		url: 'https://fonts.googleapis.com/css?family=Catamaran'.
	anHtmlRoot stylesheet			
		url: 'https://fonts.googleapis.com/css?family=Lobster'.	
	anHtmlRoot stylesheet			
		url: 'https://fonts.googleapis.com/css?family=Kranky'.							
	anHtmlRoot javascript
		url: 'https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/9.3.0/mdb.umd.min.js'.