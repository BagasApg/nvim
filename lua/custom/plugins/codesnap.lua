return {
  'mistricky/codesnap.nvim',
  version = false,
  config = function()
    require('codesnap').setup {
      show_line_number = true,
      highlight_color = '#ffffff20',
      show_workspace = true,
      snapshot_config = {
        theme = 'candy',
        window = {
          mac_window_bar = false,
          shadow = {
            radius = 20,
            color = '#00000040',
          },
          margin = {
            x = 0,
            y = 0,
          },
          border = {
            width = 1,
            color = '#ffffff30',
          },
          title_config = {
            color = '#ffffff',
            font_family = 'Pacifico',
          },
        },
        themes_folders = {},
        fonts_folders = {},
        line_number_color = '#495162',
        command_output_config = {
          prompt = '❯',
          font_family = 'CaskaydiaCove Nerd Font',
          prompt_color = '#F78FB3',
          command_color = '#98C379',
          string_arg_color = '#ff0000',
        },
        code_config = {
          font_family = 'CaskaydiaCove Nerd Font',
          breadcrumbs = {
            enable = true,
            separator = '/',
            color = '#80848b',
            font_family = 'CaskaydiaCove Nerd Font',
          },
        },
        watermark = {
          content = 'hh',
          font_family = 'Pacifico',
          color = '#ffffff',
        },
        background = {
          start = {
            x = 0,
            y = 0,
          },
          ['end'] = {
            x = 'max',
            y = 0,
          },
          stops = {
            {
              position = 0,
              color = '#6bcba5',
            },
            {
              position = 1,
              color = '#caf4c2',
            },
          },
        },
      },
    }

    vim.keymap.set('x', '<leader>cs', function()
      local start_line = vim.fn.line 'v'
      local end_line = vim.fn.line '.'
      if start_line > end_line then
        start_line, end_line = end_line, start_line
      end

      -- Exit visual mode first
      vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<Esc>', true, false, true), 'nx', false)

      local first_line = vim.api.nvim_buf_get_lines(0, start_line - 1, start_line, false)[1] or ''
      local is_php = vim.bo.filetype == 'php' or vim.fn.expand('%:e'):lower() == 'php'
      local needs_php_tag = is_php and not first_line:match '^%s*<%?php'

      if needs_php_tag then
        vim.api.nvim_buf_set_lines(0, start_line - 1, start_line - 1, false, { '<?php' })
        vim.fn.setpos("'<", { 0, start_line, 1, 0 })
        vim.fn.setpos("'>", { 0, end_line + 1, 1, 0 })
        vim.cmd(string.format('%d,%dCodeSnap', start_line, end_line + 1))

        vim.defer_fn(function() vim.api.nvim_buf_set_lines(0, start_line - 1, start_line, false, {}) end, 150)
      else
        vim.cmd(string.format('%d,%dCodeSnap', start_line, end_line))
      end
    end, { desc = '[CodeSnap] Snap selection with codesnap.nvim' })
  end,
}
