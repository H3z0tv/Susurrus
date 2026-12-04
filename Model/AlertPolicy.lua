local addonName, ns = ...
if type(ns) ~= "table" then
  ns = {}
end

-- The one place that decides whether an incoming whisper may alert the
-- player: sound, widget popup, taskbar flash and auto-open all ask here.
-- Group mentions bypass it and alert directly (they break through mute).
local AlertPolicy = {}

local MessageRequests = ns.MessageRequests or require("Susurrus.Model.MessageRequests")

-- Whether message requests alert like any whisper ("Notify for message
-- requests", on unless turned off).
function AlertPolicy.NotifyRequests(settings)
  return not (type(settings) == "table" and settings.notifyRequests == false)
end

-- settings: account settings; a message request (only while the Requests
-- inbox is on) alerts only while "Notify for message requests" is on.
function AlertPolicy.ShouldAlert(conversation, settings)
  if type(conversation) ~= "table" then
    return true
  end
  if MessageRequests.IsRequest(conversation, settings) and not AlertPolicy.NotifyRequests(settings) then
    return false
  end
  return conversation.muted ~= true
end

ns.AlertPolicy = AlertPolicy
return AlertPolicy
