function! WrapSelected(wrapper)
  normal! gv"zy
  let l:selected = getreg('z')
  cal setreg('z',a:wrapper . l:selected . a:wrapper)
  normal! gv"zp
  normal! gv
endfunction

vnoremap <buffer> <c-i> :<C-u>call WrapSelected('*')<CR>
" vnoremap <buffer> <c-b> :<C-u>call WrapSelected('**')<CR> " conflict with kitty

function! CreateMarkdownLink()
  normal! gv"ay
  let l:selected = getreg('a')
  let l:link = '[' . l:selected . ']()'
  cal setreg('a', l:link, getregtype('a'))
  normal! gv"ap
  startinsert
endfunction

vnoremap <buffer> <c-l> :<C-u>call CreateMarkdownLink()<CR>

let s:math_forms = [['', ''], ['$', '$'], ['\(', '\)'], ['$$', '$$'], ['\[', '\]']]

function! s:CycleMathSelection() abort
  let l:mode = mode()
  if l:mode !=# 'v' && l:mode !=# 'V'
    return
  endif

  " Read the active Visual selection before leaving it.
  let l:first = getpos('v')
  let l:last = getpos('.')
  let l:opts = {'type': l:mode}
  let l:region = getregionpos(l:first, l:last, l:opts)
  let l:lines = getregion(l:first, l:last, l:opts)
  let l:start_row = l:region[0][0][1] - 1
  let l:start_col = l:region[0][0][2] - 1
  let l:end_row = l:region[-1][1][1] - 1
  let l:end_col = strlen(l:lines[-1])
  if l:start_row == l:end_row
    let l:end_col += l:start_col
  endif

  let l:body = join(l:lines, "\n")
  let l:current = 0
  " Match double dollars before single dollars.
  for l:index in [3, 4, 2, 1]
    let [l:left, l:right] = s:math_forms[l:index]
    let l:body_length = strlen(l:body) - strlen(l:left) - strlen(l:right)
    if l:body_length >= 0 && strpart(l:body, 0, strlen(l:left)) ==# l:left
          \ && strpart(l:body, strlen(l:body) - strlen(l:right)) ==# l:right
      let l:current = l:index
      let l:body = strpart(l:body, strlen(l:left), l:body_length)
      break
    endif
  endfor

  let [l:left, l:right] = s:math_forms[(l:current + 1) % len(s:math_forms)]
  let l:replacement = split(l:left . l:body . l:right, "\n", 1)
  execute "normal! \<Esc>"
  call nvim_buf_set_text(0, l:start_row, l:start_col, l:end_row, l:end_col, l:replacement)

  let l:final_row = l:start_row + len(l:replacement) - 1
  let l:final_line = l:replacement[-1]
  let l:final_col = strlen(l:final_line)
  if l:mode ==# 'v' && &selection !=# 'exclusive' && l:final_col > 0
    let l:final_col = byteidx(l:final_line, strchars(l:final_line, 1) - 1)
  endif
  if l:final_row == l:start_row
    let l:final_col += l:start_col
  endif

  call nvim_win_set_cursor(0, [l:start_row + 1, l:start_col])
  execute 'normal! ' . l:mode
  call nvim_win_set_cursor(0, [l:final_row + 1, l:final_col])
endfunction

xnoremap <buffer> <silent> <c-m> <Cmd>call <SID>CycleMathSelection()<CR>
