" Session Saving

function! SaveSession()
    let l:session_dir = expand('~/.vim_sessions')
    call mkdir(l:session_dir, 'p')
    let l:session_name = substitute(substitute(getcwd(), '[/\\]', '@', 'g'), ' ', '_', 'g')
    let l:session_path = l:session_dir . '/' . l:session_name . '.vim'
    execute 'mksession! ' . l:session_path
endfunction

" When an abnormal exit occurs we will create a session
autocmd VimLeavePre * if v:exiting != 0 | call SaveSession() | endif

" Delete the session after opening
autocmd SessionLoadPost * call delete(v:this_session)

