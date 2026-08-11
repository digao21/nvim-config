local buf
local win

local function append_and_scroll_to_bottom(buf_id, win_id, new_lines)
  if not vim.api.nvim_buf_is_valid(buf_id) or not vim.api.nvim_win_is_valid(win_id) then
    return
  end

  if (type(new_lines) == 'string') then
    new_lines = vim.split(new_lines, "\n")
  end

  vim.bo[buf_id].modifiable = true
  vim.api.nvim_buf_set_lines(buf_id, -1, -1, false, new_lines)
  vim.bo[buf_id].modifiable = false

  local line_count = vim.api.nvim_buf_line_count(buf_id)
  vim.api.nvim_win_set_cursor(win_id, { line_count, 0 })
end

local original_notify = vim.notify

---@diagnostic disable-next-line: duplicate-set-field
vim.notify = function(msg, level, opts)
  if buf and win then append_and_scroll_to_bottom(buf, win, msg) end

  original_notify(msg, level, opts)
end

local function close_window()
    vim.api.nvim_win_close(win, true)
    if vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_delete(buf, {force = true})
    end

    win = nil
    buf = nil
end

local function open_window()
  -- Capture the output of the :messages command
  local messages = vim.fn.execute("messages")
  local lines = vim.split(messages, "\n")

  -- Create an unlisted scratch buffer
  buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false

  -- Open the persistent floating window
  win = vim.api.nvim_open_win(buf, true, {
      split = 'right',
      win = -1,
      width = 80
  })

  vim.wo[win].winfixbuf = true
  vim.api.nvim_win_set_cursor(win, { #lines, 0 })

  -- Set option to close the float easily with 'q'
  vim.keymap.set("n", "q", close_window, { buffer = buf, silent = true })
end

local function toggle_window()
    if buf then close_window()
    else open_window()
    end
end

vim.keymap.set('n', '<leader>l', toggle_window)
