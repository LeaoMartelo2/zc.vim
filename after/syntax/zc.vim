if exists("b:current_syntax") | finish | endif

let s:old_syntax = get(b:, 'current_syntax', 'zc')
unlet! b:current_syntax
syntax include @cCode syntax/c.vim
let b:current_syntax = s:old_syntax

syntax keyword zcStatement if else switch case default return fn defer println print eprintln eprint trait self include
    \ containedin=ALLBUT,zcString,zcRawBlock

syntax keyword zcBoolean true false
    \ containedin=ALLBUT,zcString,zcRawBlock

syntax keyword zcRepeat for while do 
    \ containedin=ALLBUT,zcString,zcRawBlock

syntax keyword zcType int uint i8 I8 i16 I16 i32 I32 i64 I64 i128 I128 
    \ u8 U8 u16 U16 u32 U32 u64 U64 u128 U128 isize usize byte 
    \ f32 F32 f64 F64 bool char string var U0 u0 void 
    \ containedin=ALLBUT,zcString,zcRawBlock

syntax keyword zcStorageClass const static mut explicit defer autofree 
    \ impl comptime 
    \ containedin=ALLBUT,zcString,zcRawBlock

syntax keyword zcStructure struct union enum 
    \ containedin=ALLBUT,zcString,zcRawBlock

syntax match zcNumber "\<\d\+\>" containedin=ALLBUT,zcString,zcRawBlock
syntax match zcNumber "\<0x[0-9a-fA-F]\+\>" containedin=ALLBUT,zcString,zcRawBlock
syntax match zcNumber "\<\d\+\.\d*\(e[+-]\?\d\+\)\?\>" containedin=ALLBUT,zcString,zcRawBlock

syntax match zcComment "//.*$" containedin=ALLBUT,zcString,zcRawBlock
syntax match zcSpecial "\.\.\|!\|?\|:\|->" containedin=ALLBUT,zcString,zcRawBlock
syntax match zcEscape /\\[ntr\\"]/ contained

syntax region zcConstantBlock
    \ start="constant\s*{"
    \ end="}"
    \ transparent
    \ fold

syntax region zcRawBlock
    \ start="raw\s*{"
    \ end="}"
    \ contains=@cCode
    \ keepend
    \ extend

syntax region zcString 
    \ start=/"/ skip=/\\"/ end=/"/ 
    \ contains=zcEscape,zcInterpolation 
    \ oneline 
    \ containedin=ALLBUT,zcRawBlock

syntax region zcString 
    \ start=/'/ skip=/\\'/ end=/'/ 
    \ contains=zcEscape,zcInterpolation 
    \ oneline 
    \ containedin=ALLBUT,zcRawBlock

syntax region zcInterpolation start=/{/ end=/}/ contained display

hi def link zcStatement Statement
hi def link zcBoolean Boolean
hi def link zcNumber Number
hi def link zcRepeat Repeat
hi def link zcType Type
hi def link zcStorageClass StorageClass
hi def link zcStructure Structure
hi def link zcComment Comment
hi def link zcSpecial Operator
hi def link zcString String
hi def link zcEscape SpecialChar
hi def link zcInterpolation StorageClass

let b:current_syntax = "zc"
