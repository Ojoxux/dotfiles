-- Minimal Rex configuration (~/.config/rex/init.lua)
-- Reload after edits with: rex config reload

local home = os.getenv("HOME") or ""

-- One-shot action to import koda-light / koda-dark and sync terminal settings
-- with config/ghostty/config. Run from Command Palette (Cmd+Shift+P):
--   "Apply Dotfiles Appearance"
rex.action{
  name = "apply_dotfiles_appearance",
  title = "Apply Dotfiles Appearance",
  description = "Import koda themes and match Ghostty font, cursor, and Option key settings",
  keywords = "theme font koda ghostty appearance setup",
  run = function()
    rex.client.queue("client.theme.import", { path = home .. "/.config/rex/themes/koda-light" })
    rex.client.queue("client.theme.import", { path = home .. "/.config/rex/themes/koda-dark" })
    rex.client.queue("client.setting.themes.light.palette", { value = "koda-light" })
    rex.client.queue("client.setting.themes.dark.palette", { value = "koda-dark" })
    rex.client.queue("client.setting.terminal.typography.font", { value = "OpenMono Nerd" })
    rex.client.queue("client.setting.terminal.typography.size", { value = 14 })
    rex.client.queue("client.setting.terminal.colors.bold_bright", { value = "always" })
    rex.client.queue("client.setting.terminal.cursor.style", { value = "block" })
    rex.client.queue("client.setting.terminal.cursor.blink", { value = "normal" })
    rex.client.queue("client.setting.terminal.keyboard.option", { value = "left_sends_alt" })
  end,
}
