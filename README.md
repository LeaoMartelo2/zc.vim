## Synxtax highlight for [Zen-C](https://github.com/z-libs/Zen-C) 

If you are here you are here you know what Zen-C is and how do install this on vim.

```vim
Plug 'LeaoMartelo2/zc.vim'
```

<img src="readme/1.png"/>

### Current issues:

- Some keyword highlights leak inside comments in raw{} blocks (where it uses regular C highlight)
- "string {interpolation}" highlight leak inside strings in raw{} blocks
