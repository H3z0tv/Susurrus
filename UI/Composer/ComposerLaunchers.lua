local addonName, ns = ...
if type(ns) ~= "table" then
  ns = {}
end

local Theme = ns.Theme or require("Susurrus.UI.Theme")
local UIHelpers = ns.UIHelpers or require("Susurrus.UI.Helpers")
local ReactionAssets = ns.ChatBubbleReactionAssets or require("Susurrus.UI.ChatBubble.ReactionAssets")
local LauncherButton = ns.ComposerLauncherButton or require("Susurrus.UI.Composer.LauncherButton")
local EmojiPicker = ns.ComposerEmojiPicker or require("Susurrus.UI.Composer.EmojiPicker")
local QuickReplyPicker = ns.ComposerQuickReplyPicker or require("Susurrus.UI.Composer.QuickReplyPicker")
local QuickReplies = ns.QuickReplies or require("Susurrus.Model.QuickReplies")

-- The composer's picker buttons (quick replies, emoji) and their pickers.
-- Picks are inserted at the input's cursor; nothing is ever sent from here.
local ComposerLaunchers = {}

local function quickReplyIconColor()
  return Theme.COLORS.action_icon or Theme.COLORS.text_secondary
end

-- options = { enabled, getMaxBytes, getQuickReplies }
function ComposerLaunchers.Create(factory, pane, input, options)
  local enabled = options.enabled == true
  local function isEnabled()
    return enabled
  end
  local emojiPicker, quickReplyPicker

  local emojiButton = LauncherButton.Create(factory, pane, {
    tooltip = "Emojis",
    isEnabled = isEnabled,
    onClick = function()
      emojiPicker:toggle()
    end,
  })
  -- A plain line smiley in the button grey, accent coloured on hover.
  emojiButton.icon:SetTexture(Theme.TEXTURES.emote_icon)
  emojiButton.icon:SetTexCoord(0, 1, 0, 1)
  local paintEmojiButton = emojiButton.paint
  function emojiButton.paint(hovered)
    paintEmojiButton(hovered)
    UIHelpers.applyVertexColor(emojiButton.icon, hovered and Theme.COLORS.accent or quickReplyIconColor())
  end
  emojiButton.paint(false)

  local quickReplyButton = LauncherButton.Create(factory, pane, {
    tooltip = "Quick replies",
    hint = "Edit this list in Options > Behavior.",
    isEnabled = isEnabled,
    onClick = function()
      quickReplyPicker:toggle()
    end,
  })
  quickReplyButton.icon:SetTexture(Theme.TEXTURES.quick_reply_icon)
  UIHelpers.applyVertexColor(quickReplyButton.icon, quickReplyIconColor())

  -- Insert only when the whole text still fits the current cap.
  local function insertAtCursor(text)
    if not enabled then
      return
    end
    if #(input:GetText() or "") + #text <= options.getMaxBytes() then
      input:Insert(text)
    end
    if input.SetFocus then
      input:SetFocus()
    end
  end

  emojiPicker = EmojiPicker.Create(factory, pane, emojiButton, function(key)
    insertAtCursor(":" .. key .. ":")
  end)
  quickReplyPicker = QuickReplyPicker.Create(factory, pane, quickReplyButton, function()
    return QuickReplies.List(options.getQuickReplies and options.getQuickReplies() or nil)
  end, insertAtCursor)

  local launchers = {
    emojiButton = emojiButton,
    emojiPicker = emojiPicker,
    quickReplyButton = quickReplyButton,
    quickReplyPicker = quickReplyPicker,
  }

  function launchers.setEnabled(nextEnabled)
    enabled = nextEnabled == true
    emojiButton.paint(false)
    quickReplyButton.paint(false)
    emojiPicker:setEnabled(enabled)
    quickReplyPicker:setEnabled(enabled)
  end

  function launchers.refreshTheme()
    emojiButton.paint(enabled and emojiButton:IsMouseOver())
    quickReplyButton.paint(enabled and quickReplyButton:IsMouseOver())
    UIHelpers.applyVertexColor(quickReplyButton.icon, quickReplyIconColor())
    emojiPicker:refreshTheme()
    quickReplyPicker:refreshTheme()
  end

  launchers.setEnabled(enabled)
  return launchers
end

ns.ComposerLaunchers = ComposerLaunchers
return ComposerLaunchers
