local addonName, ns = ...
if type(ns) ~= "table" then
  ns = {}
end

-- How messages are drawn: "lines" (the 0.3.0 look: every message on the
-- left under its sender's name, no bubble behind it) or "bubbles" (the old
-- look: yours on the right in a coloured bubble).
local MessageStyle = {}

MessageStyle.LINES = "lines"
MessageStyle.BUBBLES = "bubbles"
MessageStyle.DEFAULT = MessageStyle.LINES

-- Lines use nearly the whole pane width; bubbles keep their own limit.
MessageStyle.LINE_MAX_WIDTH_PCT = 0.94

function MessageStyle.Normalize(value)
  if value == MessageStyle.BUBBLES then
    return MessageStyle.BUBBLES
  end
  return MessageStyle.LINES
end

-- Lines are the only style since 0.3.0.
function MessageStyle.Get()
  return MessageStyle.LINES
end

function MessageStyle.IsLines()
  return MessageStyle.Get() == MessageStyle.LINES
end

ns.ChatBubbleMessageStyle = MessageStyle
return MessageStyle
