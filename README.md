# CTViz
Visualisation tool - written in Pharo using the Seaside web framework

Add Dependencies :-
```
Metacello new
	baseline: 'Boardwalk';
	repository: 'github://ba-st/Boardwalk:v6/source';
	load.
	
Metacello new
  repository: 'github://pharo-rdbms/Pharo-SQLite3/src';
  baseline: 'SQLite3';
  load.

Metacello new
  baseline: 'Teapot';
  repository: 'github://zeroflag/Teapot/source';
  load.

Metacello new
  repository: 'github://svenvc/NeoCSV/repository';
  baseline: 'NeoCSV';
  load.

Metacello new
  repository: 'github://svenvc/NeoJSON/repository';
  baseline: 'NeoJSON';
  load.

Metacello new
  baseline: 'CTViz';
  repository: '/Users/richardpillar/GitHub/CTViz';
  load.
```
Add the `WAOnlineLibrary` class from the `Boardwalk` package (ba-st on GitHub)

If there are issues loading any of the libraries needed by this app then :-
```
CTVizRootTask register.
```
Edit the `register` method as required.

And `start` :-
```
ZnZincServerAdaptor startOn: 8080.
```

Have Fun.
