return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      mappings = {
        -- first key is the mode
        n = {

          ["<Leader>gf"] = function()
            local file = vim.fn.expand "<cfile>"

            if file == "" then
              return
            end

            while true do
              local n
              file, n = file:gsub("^../", "")
              if n == 0 then
                break
              end
            end
            print(file)

            vim.cmd "stopinsert"
            vim.defer_fn(function()
              vim.notify("Opening file: " .. file, vim.log.levels.INFO, { title = "ToggleTerm gf" })
              -- Go to the window above (assuming terminal is in bottom split)
              vim.cmd "wincmd k"
              -- Open the file in that window
              vim.cmd("edit " .. vim.fn.fnameescape(file))
              -- if lineno ~= "" then
              --   vim.cmd(lineno)
              -- end
            end, 20)
          end,
        },
      },
    },
  },
}
