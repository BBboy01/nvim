local builtin = require('fzf-lua.previewer.builtin').buffer_or_file
local previewer = builtin:extend()
local formats = { png = true, jpg = true, jpeg = true, gif = true, webp = true }

-- PNG stores the pixel dimensions as two big-endian integers in IHDR.
local function dimension(data, offset)
  local a, b, c, d = data:byte(offset, offset + 3)
  return ((a * 256 + b) * 256 + c) * 256 + d
end

local function placement(win, data)
  if not data or #data < 33 or data:sub(1, 16) ~= '\137PNG\r\n\26\n\0\0\0\13IHDR' then
    return
  end
  local cols, rows = vim.api.nvim_win_get_width(win), vim.api.nvim_win_get_height(win)
  local w, h = dimension(data, 17), dimension(data, 21)
  if w == 0 or h == 0 then
    return
  end
  -- Terminal cells are approximately twice as tall as they are wide.
  local scale = math.min(cols / w, rows * 2 / h)
  local width = math.max(1, math.floor(w * scale + 0.5))
  local height = math.max(1, math.floor(h * scale / 2 + 0.5))
  local pos = vim.fn.screenpos(win, 1, 1)
  return {
    row = pos.row + math.floor((rows - height) / 2),
    col = pos.col + math.floor((cols - width) / 2),
    width = width,
    height = height,
  }
end

function previewer:populate_terminal_cmd(buf, entry)
  local path = entry.path
  local ext = path and vim.fn.fnamemodify(path, ':e'):lower()
  if not formats[ext] or vim.fn.filereadable(path) == 0 then
    return builtin.populate_terminal_cmd(self, buf, entry)
  end

  entry.do_not_cache = true
  entry.no_scrollbar = true
  self:set_preview_buf(buf, true)
  self:preview_buf_post(entry, true)
  local win = self.win.preview_winid
  local image, job
  vim.api.nvim_buf_attach(buf, false, {
    on_detach = function()
      if job then
        job:close()
      end
      if image then
        vim.ui.img.del(image)
      end
    end,
  })

  local function display(data)
    if not vim.api.nvim_win_is_valid(win) or vim.api.nvim_win_get_buf(win) ~= buf then
      return
    end
    local opts = placement(win, data)
    if not opts then
      vim.api.nvim_buf_set_lines(buf, 0, -1, false, { 'Unable to preview image' })
      return
    end
    image = vim.ui.img.set(data, opts)
  end

  if ext == 'png' then
    require('fzf-lua.utils').read_file_async(path, vim.schedule_wrap(display))
  else
    local cmd = { 'magick', path .. '[0]', '-auto-orient', '-thumbnail', '1600x1600>', 'png:-' }
    job = vim.system(
      cmd,
      {},
      vim.schedule_wrap(function(result)
        display(result.code == 0 and result.stdout or nil)
      end)
    )
  end
  return true
end

return previewer
