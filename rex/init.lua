-- Rex configuration. rex/install.sh links this to ~/.config/rex/init.lua.
-- cmd+k retains Rex's default session picker.
rex.bind("cmd+r", "client.config.reload")
rex.bind("shift+cmd+r", "client.config.reload")

-- rex-summon (~/Code/rex-summon): cmd+; asks, shift+cmd+; shows or hides.
-- rex/install.sh links the module only when that checkout exists, so a
-- machine without it still loads the rest of this file.
local has_summon, summon = pcall(require, "rex-summon")
if has_summon then
  summon.setup{
    model = "claude-code/claude-haiku-5-5",
    extensions = {
      os.getenv("HOME") .. "/.pi/agent/git/github.com/earendil-works/pi-claude-code/src/index.ts",
    },
  }
end
