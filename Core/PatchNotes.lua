local addonName, ns = ...
if type(ns) ~= "table" then
  ns = {}
end

local PatchNotes = {
  version = "0.3.2",
  date = "2026-12-03",
  lines = {
    "Message requests now notify you like any whisper: sound, pop-up and a count on the icon badge. New switch in Settings > Whispers: Notify for message requests (on by default). Turn it off to let requests wait quietly in the Requests tab.",
  },
}

ns.PatchNotes = PatchNotes

return PatchNotes
