local addonName, ns = ...
if type(ns) ~= "table" then
  ns = {}
end

-- The three messenger layouts (Settings > Appearance > Layout). All use the
-- Nightfall theme and line-style messages; they differ in how much shows:
--   names     : the full chat list with names, no portraits beside messages
--   portraits : the icon column, a class portrait at the start of each
--               block of messages (the default)
--   compact   : the icon column, no portraits, times on the right, and the
--               Whispers/Groups/Channels tabs on top of the window
-- Tabs and the starting chat list are built once, so a change needs /reload.
local ChatLayout = {}

ChatLayout.NAMES = "names"
ChatLayout.PORTRAITS = "portraits"
ChatLayout.COMPACT = "compact"
ChatLayout.DEFAULT = ChatLayout.PORTRAITS
ChatLayout.KEYS = { ChatLayout.NAMES, ChatLayout.PORTRAITS, ChatLayout.COMPACT }

-- Left edge for line-style messages without portraits.
ChatLayout.PLAIN_EDGE_INSET = 12

local VALID = { names = true, portraits = true, compact = true }

function ChatLayout.Normalize(value)
  if VALID[value] then
    return value
  end
  return ChatLayout.DEFAULT
end

function ChatLayout.Get()
  local db = _G.SusurrusDB
  local settings = type(db) == "table" and db.settings or nil
  return ChatLayout.Normalize(type(settings) == "table" and settings.chatLayout or nil)
end

function ChatLayout.ShowPortraits()
  return ChatLayout.Get() == ChatLayout.PORTRAITS
end

function ChatLayout.TimesOnRight()
  return ChatLayout.Get() == ChatLayout.COMPACT
end

function ChatLayout.TabsOnTop()
  return ChatLayout.Get() == ChatLayout.COMPACT
end

-- Whether the chat list starts as the icon column for this layout.
function ChatLayout.StartsCollapsed(layout)
  return ChatLayout.Normalize(layout) ~= ChatLayout.NAMES
end

-- Left edge of messages and their name lines.
function ChatLayout.EdgeInset(defaultInset)
  if ChatLayout.ShowPortraits() then
    return defaultInset
  end
  return ChatLayout.PLAIN_EDGE_INSET
end

ns.ChatLayout = ChatLayout
return ChatLayout
