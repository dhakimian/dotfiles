""" op_secret_ref_prefix should be a 1password secret reference minus the last section containing the specific field
""" e.g.: 'op://MyVault/mydatabase_prod' (without a trailing slash; the fields are appended to it within the function)
""function s:assemble_connection_string_old(with_schema, op_secret_ref_prefix)
""	let l:conn_string = 'type=MYSQL'
""	let l:conn_string .= ':host={{ ' . a:op_secret_ref_prefix . '/server }}'
""	if (a:with_schema)
""		let l:conn_string .= ':dbname={{ ' . a:op_secret_ref_prefix . '/database }}'
""	endif
""	let l:conn_string .= ':user={{ ' . a:op_secret_ref_prefix . '/username }}'
""	let l:conn_string .= ':passwd={{ ' . a:op_secret_ref_prefix . '/password }}'
""
""	return l:conn_string
""	"return system('op inject <<<"' . l:conn_string . '"')
""endfunction
""
""function s:assemble_connection_string(with_schema, db_item)
""	let l:conn_string = 'type=MYSQL'
""	let l:conn_string .= ':host=' . a:db_item[0]["value"]
""	if (a:with_schema)
""		let l:conn_string .= ':dbname=' . a:db_item[1]["value"]
""	endif
""	let l:conn_string .= ':user=' . a:db_item[2]["value"]
""	let l:conn_string .= ':passwd=' . a:db_item[3]["value"]
""	return l:conn_string
""endfunction
""
""function s:get_op_db_item(vault, name)
""	return json_decode(system('op item get ' . a:name . ' --vault ' . a:vault . ' --format json --fields label=server,label=database,label=username,label=password'))
""endfunction


let s:connstrings_file = system('~/.vim/populate_dbext_connstrings.sh')
execute 'source ' . s:connstrings_file
execute 'silent !rm ' . s:connstrings_file

let g:dbext_default_use_sep_result_buffer = 1
let g:dbext_default_buffer_lines = 30
let g:dbext_default_history_size = 100
"let g:dbext_default_display_cmd_line = 1
let g:dbext_default_passwd_use_secret = 1
"let g:dbext_default_prompt_for_variables = 1
"let g:dbext_default_always_prompt_for_variables = 1
let g:dbext_default_ignore_variable_regex = '\(in\|out\|inout\|declare\|set\|variable\|/\|@\)' "remove exp to ignore quoted vars
