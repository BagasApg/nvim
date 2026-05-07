local opt = vim.opt

opt.number = true            -- Munculkan angka baris
opt.relativenumber = true    -- Angka baris relatif (wajib buat navigasi cepat)
opt.mouse = "a"              -- Mouse tetap aktif (buat scroll/klik)
opt.ignorecase = true        -- Cari kata tidak case-sensitive
opt.smartcase = true         -- Jadi sensitive kalau ada huruf kapital
opt.termguicolors = true     -- Biar warna WezTerm keluar
opt.tabstop = 4              -- Ukuran tab
opt.shiftwidth = 4
opt.expandtab = true         -- Ubah tab jadi spasi
opt.cursorline = true        -- Highlight baris kursor
opt.clipboard = "unnamedplus" -- Sinkron ke clipboard Windows
