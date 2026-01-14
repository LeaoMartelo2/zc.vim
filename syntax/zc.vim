if exists("b:current_syntax")
    finish
endif

syntax keyword zcStatement if else switch case default return fn defer

syntax keyword zcRepeat for while do

syntax keyword zcType int uint i8 I8 i16 I16 i32 I32 i64 I64 i128 I128 
syntax keyword zcType u8 U8 u16 U16 u32 U32 u64 U64 u128 U128
syntax keyword zcType isize usize
syntax keyword zcType byte
syntax keyword zcType f32 F32 f64 F64
syntax keyword zcType bool char string var
syntax keyword zcType U0 u0 void

syntax keyword zcStorageClass volatile const static mut explicit defer autofree impl comptime

syntax keyword zcStructure struct union enum

syntax match zcComment "//.*$"

syntax match zcSpecial "\.\."
syntax match zcSpecial "!"
syntax match zcSpecial "?"
syntax match zcSpecial ":"
syntax match zcSpecial "->"

syntax cluster zcAll contains=zcStatement,zcRepeat,zcType,zcStorageClass,zcSpecial,zcStructure

syntax match zcEscape /\\[ntr\\"]/ contained

syntax region zcString start=/"/ skip=/\\"/ end=/"/ contains=zcEscape,zcInterpolation
syntax region zcString start=/'/ skip=/\\'/ end=/'/ contains=zcEscape,zcInterpolation

syntax region zcInterpolation start=/{/ end=/}/ contained display

hi def link zcStatement Statement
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
