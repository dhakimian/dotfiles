"function s:urlencode(string)
"	return substitute(iconv(a:string, 'latin1', 'utf-8'),'[^A-Za-z0-9_.~-]','\="%".printf("%02X",char2nr(submatch(0)))','g')
"endfunction
"let g:dbcon_tsdb =      'mysql://<user>:<pass>@<host>/<schema>'
