hooks
style 
	^ '
table {
    margin: 0 auto;
    width: 100%;
    clear: both;
    border-collapse: collapse;
    table-layout: fixed;
    word-wrap:break-word;
  }
  table tr {
    line-height: 1.25;
  }
  table tr th {
    font-size: 1.2em;
    cursor: pointer;
    outline: none;
  }
  td {
    font-size: 1.1rem;
    padding:10px 5px;
    font-weight: 600;
  }
  table.dataTable tbody td {  
	padding: 10px 10px;
  }
  .dataTables_length {
    display: none;
  }
  .dataTables_wrapper .dataTables_filter { float: left; text-align: right; }
  .dataTables_filter label {
    font-weight: 600;
  }
  .dataTables_info {
    margin-bottom: 10px;
  }
  #summary-table_previous { color: #fff !important; }
  #summary-table_next { color: #fff !important; }
'