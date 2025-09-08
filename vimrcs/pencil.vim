" vim-pencil config

let g:pencil#wrapModeDefault = 'soft'
let g:pencil#textwidth = 120

augroup pencil
  autocmd!
  autocmd FileType markdown,mkd call pencil#init()
  autocmd FileType text         call pencil#init()
augroup END
