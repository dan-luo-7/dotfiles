-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Keep cursor centered when jumping half-pages / searching.
map("n", "<C-d>", "<C-d>zz", { desc = "Half-page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half-page up (centered)" })
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Prev search result (centered)" })

-- Keep yanked text when pasting over a selection.
map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking selection" })

-- Save / quit (your previous muscle memory). NOTE: these shadow LazyVim's
-- <leader>w (window prefix) and <leader>q (quit/session prefix) which-key
-- groups. LazyVim also provides <C-s> to save and <leader>qq to quit all.
-- Remove these two lines if you'd rather keep the LazyVim prefixes.
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit window" })

-- The following were in your old config but are ALREADY LazyVim defaults,
-- so they are intentionally not redefined here:
--   <Esc> clear search highlight, <C-h/j/k/l> window nav, <C-arrows> resize,
--   visual J/K move lines, <S-h>/<S-l> buffers, <leader>bd delete buffer,
--   [d / ]d diagnostics.
