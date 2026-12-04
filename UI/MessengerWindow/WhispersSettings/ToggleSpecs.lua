local addonName, ns = ...
if type(ns) ~= "table" then
  ns = {}
end

local Localization = ns.Localization or require("Susurrus.Locale.Localization")

-- The Whispers panel's toggle rows, in display order, plus their defaults.
-- Specs carry the same `key` / `labelKey` fields as the Behavior specs.
local ToggleSpecs = {}

ToggleSpecs.DEFAULTS = {
  hideFromDefaultChat = true,
  autoOpenIncoming = false,
  autoOpenOutgoing = true,
  requestsInbox = true,
  notifyRequests = true,
  shareTypingStatus = true,
  shareReadReceipts = true,
  showInviteLink = true,
  receiveRestrictedWhispers = true,
}

local function text(key)
  return Localization.Text(key)
end

function ToggleSpecs.Build(config, onChange)
  local specs = {
    {
      key = "hideFromDefaultChat",
      labelKey = "Hide whispers from default chat",
      anchorOffsetY = -24,
      initial = config.hideFromDefaultChat == true,
      onChange = function(value)
        onChange("hideFromDefaultChat", value)
      end,
      tooltipLines = {
        text("Hide whispers from default chat"),
        text("Prevents whisper messages from appearing in the default WoW chat frame."),
        " ",
        text(
          "|cffff8080Note:|r In Mythic+ content, Blizzard's /r reply and R-keybind may fail while this is enabled (WoW 12.0 secret-value taint on chatEditLastTell). Use |cffffff00/wr|r (or bind /wr to R via macro) to reply safely."
        ),
      },
    },
    {
      key = "autoOpenIncoming",
      labelKey = "Auto-open on incoming whisper",
      initial = config.autoOpenIncoming == true,
      onChange = function(value)
        onChange("autoOpenIncoming", value)
      end,
      tooltipLines = {
        text("Auto-open on incoming whisper"),
        text("Opens the messenger when you receive a whisper. Disabled during combat."),
      },
    },
    {
      key = "autoOpenOutgoing",
      labelKey = "Auto-open on outgoing whisper",
      initial = config.autoOpenOutgoing ~= false,
      onChange = function(value)
        onChange("autoOpenOutgoing", value)
      end,
      tooltipLines = {
        text("Auto-open on outgoing whisper"),
        text("Opens the messenger when you send a whisper, press Reply, or whisper from the friends list. Disabled during combat."),
      },
    },
    {
      key = "requestsInbox",
      labelKey = "Put whispers from strangers in Requests",
      initial = config.requestsInbox ~= false,
      onChange = function(value)
        onChange("requestsInbox", value)
      end,
      tooltipLines = {
        text("Put whispers from strangers in Requests"),
        text(
          "Whispers from players who are not your friends, guildmates or group members go to a Requests tab."
        ),
      },
    },
    {
      key = "notifyRequests",
      labelKey = "Notify for message requests",
      initial = config.notifyRequests ~= false,
      onChange = function(value)
        onChange("notifyRequests", value)
      end,
      tooltipLines = {
        text("Notify for message requests"),
        text("A whisper in Requests plays the sound, shows the pop-up and counts on the icon badge, like any whisper. Turn off to let requests wait quietly."),
      },
    },
    {
      key = "shareTypingStatus",
      labelKey = "Share typing status",
      initial = config.shareTypingStatus ~= false,
      onChange = function(value)
        onChange("shareTypingStatus", value)
      end,
      tooltipLines = {
        text("Share typing status"),
        text("Lets contacts who also use Susurrus Chat see when you are typing a whisper to them."),
      },
    },
    {
      key = "shareReadReceipts",
      labelKey = "Send read receipts",
      initial = config.shareReadReceipts ~= false,
      onChange = function(value)
        onChange("shareReadReceipts", value)
      end,
      tooltipLines = {
        text("Send read receipts"),
        text("Lets contacts who also use Susurrus Chat see when you have read their whispers."),
      },
    },
    {
      key = "showInviteLink",
      labelKey = "Show invite link",
      initial = config.showInviteLink ~= false,
      onChange = function(value)
        onChange("showInviteLink", value)
      end,
      tooltipLines = {
        text("Show invite link"),
        text("Shows an (Invite to SC) link in the chat header. Clicking it whispers that player a short message about this addon."),
      },
    },
    {
      key = "receiveRestrictedWhispers",
      labelKey = "Receive whispers from Mythic and raid fights",
      initial = config.receiveRestrictedWhispers ~= false,
      onChange = function(value)
        onChange("receiveRestrictedWhispers", value)
      end,
      tooltipLines = {
        text("Receive whispers from Mythic and raid fights"),
        text(
          "Whispers that arrive during Mythic+ and raid boss fights are saved and added to your Whispers tab once the fight is over. Turn off to leave them in the default chat only."
        ),
      },
    },
  }
  for _, spec in ipairs(specs) do
    spec.label = text(spec.labelKey)
  end
  return specs
end

ns.MessengerWindowWhispersToggleSpecs = ToggleSpecs
return ToggleSpecs
