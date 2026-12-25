vim.g.mapleader = " "
vim.keymap.set("n", "<leader>v", "<cmd>Ex<CR>")

local builtin = require('telescope.builtin')

vim.keymap.set('n', '<leader>ff', function() require('telescope.builtin').find_files() end)
vim.keymap.set('n', '<C-p>',      function() require('telescope.builtin').git_files() end)
vim.keymap.set('n', '<leader>ps', function()
    require('telescope.builtin').grep_string({ search = vim.fn.input("Grep > ") })
end)

vim.keymap.set('n', '<leader>n', function()
  vim.o.number = not vim.o.number
  vim.wo.relativenumber = not vim.wo.relativenumber
end)
vim.keymap.set('n', '<C-n>', function()
  vim.o.number = not vim.o.number
  vim.wo.relativenumber = not vim.wo.relativenumber
end)

vim.keymap.set('n', '<C-a>', ':%y+<CR>', { noremap = true, silent = true, desc = 'Copy Entire File' })

vim.keymap.set('i', '<C-BS>', '<C-w>', { noremap = true, silent = true, desc = 'Delete previous word' })

local function run_current_file(paste_clipboard)
  vim.cmd("w")

  local ft = vim.bo.filetype
  local cmd = ""

  if ft == "cpp" then
    cmd = "g++ -Wall -O2 % -o %:r && ./%:r"
  elseif ft == "python" then
    cmd = "python3 %"
  elseif ft == "c" then
    cmd = "gcc -Wall % -lm -o %:r && ./%:r"
  else
    print("Filetype não suportado: " .. ft)
    return
  end

  vim.cmd("botright vs | terminal " .. cmd)

  if not paste_clipboard then
    return
  end

  -- Lê a área de transferência do sistema (+), com fallback para o registro padrão (")
  local clip = vim.fn.getreg("+")
  if clip == "" then
    clip = vim.fn.getreg('"')
  end

  if clip ~= "" then
    -- Garante um Enter (\n) no final para o terminal liberar a última linha para o programa
    if clip:sub(-1) ~= "\n" then
      clip = clip .. "\n"
    end
    pcall(vim.fn.chansend, vim.b.terminal_job_id, clip)
  end
end

vim.keymap.set("n", "<F5>", function()
  run_current_file(false)
end, { desc = "Executar arquivo atual" })

vim.keymap.set("n", "<F2>", function()
  run_current_file(true)
end, { desc = "Executar arquivo atual e colar entrada" })
vim.keymap.set("n", "<F7>", function()
  if vim.bo.modified and vim.bo.buftype == "" and vim.api.nvim_buf_get_name(0) ~= "" then
    vim.cmd("update")
  end

  local file = vim.fn.expand("%")
  local file_noext = vim.fn.expand("%:r")

  if vim.bo.filetype == "c" then

    local cmd = string.format("gcc -Wall %s -o %s -lncurses && ./%s", 
      vim.fn.shellescape(file), 
      vim.fn.shellescape(file_noext), 
      vim.fn.shellescape(file_noext)
    )

    vim.cmd("botright vs | terminal " .. cmd)
  else
    print("Filetype não suportado: " .. vim.bo.filetype)
  end
end, { desc = "Compilar e executar arquivo C" })
vim.keymap.set("n", "<F6>", function()
  vim.cmd("w")

  local ft = vim.bo.filetype
  local cmd = ""

  if ft == "cpp" then
    cmd = "g++ -std=c++17 -Wall -O2 % -o %:r"
  elseif ft == "python" then
    cmd = "python3 -m py_compile %"
  else
    print("Filetype não suportado: " .. ft)
    return
  end

  vim.cmd("botright vs | terminal " .. cmd)
end, { desc = "Build current file" })
vim.keymap.set("n", "<C-5>", function()
  vim.cmd("w")

  local ft = vim.bo.filetype
  local cmd = ""

  if ft == "cpp" then
    cmd = "g++ -std=c++17 -Wall -O2 % -o %:r && ./%:r"
  elseif ft == "python" then
    cmd = "python3 %"
  else
    print("Filetype não suportado: " .. ft)
    return
  end

  vim.cmd("botright vs | terminal " .. cmd)
end)
--[[
vim.keymap.set("n", "<F8>", function()
  local dap = require("dap")

  -- salva arquivo
  vim.cmd("w")

  -- nome do executável
  local exe = vim.fn.expand("%:r")

  -- compila com debug
  local cmd = string.format("g++ -std=c++17 -g %s -o %s", vim.fn.expand("%"), exe)
  local result = os.execute(cmd)

  if result ~= 0 then
    print("Erro na compilação!")
    return
  end

  -- inicia debug direto no executável
  dap.run({
    type = "cppdbg",
    request = "launch",
    name = "Debug current file",
    program = vim.fn.getcwd() .. "/" .. exe,
    cwd = "${workspaceFolder}",
    stopAtEntry = true,
  })
end)
--]]
vim.keymap.set("n", "<F8>", function()
  local dap = require("dap")

  -- salva arquivo
  vim.cmd("w")

  -- nome do executável
  local exe = vim.fn.expand("%:r")
  local exe_path = vim.fn.getcwd() .. "/" .. exe

  -- compila com debug (melhor para debug: -O0)
  local cmd = string.format("g++ -std=c++17 -g -O0 %s -o %s", vim.fn.expand("%"), exe)
  local result = os.execute(cmd)

  if result ~= 0 then
    print("Erro na compilação!")
    return
  end

  -- inicia debug com codelldb
  dap.run({
    type = "codelldb", 
    request = "launch",
    name = "Debug current file (codelldb)",
    program = exe_path,
    cwd = vim.fn.getcwd(),
    stopAtEntry = true,
    console = "integratedTerminal", 
  })
end)
vim.keymap.set("v", "<C-c>", '"+y', { noremap = true, silent = true })
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])
