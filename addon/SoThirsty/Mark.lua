-- "Mark myself while I drink" (spec 8.6). Opt-in. When I'm the healer in a group and I sit
-- down to drink, the addon puts a raid marker on me, and takes it off when I stand, when a
-- fight starts, or when I right-click the drink button. The whole group sees it, with or
-- without the addon: it is the one signal that reaches a tank who hasn't installed anything.
-- Silent: no chat, no sound. Unproven on Forever (spec 16 Q30), so every call is guarded.
local _, ns = ...

local Mark = {}
ns.Mark = Mark

local mine        -- the marker we put up, while it is up
local dismissed   -- I said "ready": don't put it back for this drink
Mark.works = nil  -- nil: not tried yet. false: this client refused.

-- The marker on me now: its number, nil for none, or false when the game won't say.
local function current()
  if not GetRaidTargetIndex then return false end
  local ok, index = pcall(GetRaidTargetIndex, "player")
  if not ok or ns.IsSecret(index) then return false end
  -- Some clients answer 0 for "none"; 0 is true in Lua, so it has to become nil here.
  if type(index) ~= "number" or index < 1 then return nil end
  return index
end
Mark.Current = current

local function set(index)
  if not SetRaidTarget then return false end
  return (pcall(SetRaidTarget, "player", index))
end

local known = {}
local function wanted()
  local s = ns.Settings()
  local h = ns.Roster.ByUnit("player")
  local dead = UnitIsDeadOrGhost("player")
  known.enabled = s.enabled == true
  known.zoneOk = ns.ZoneOk() and true or false
  known.inCombat = ns.Combat.Is()
  known.dead = not ns.IsSecret(dead) and dead == true
  known.healer = h ~= nil
  known.grouped = ns.Roster.GroupUnits() ~= nil
  known.drinking = h ~= nil and h.drinking == true
  return ns.Levels.ShouldMark(known, s.button.mark == true)
end

-- For /sot debug mark: each thing the rule looks at, and its answer.
function Mark.Why()
  local want = wanted()
  return known, want, ns.Settings().button.mark == true, mine, Mark.works
end

-- Takes our marker off. One that somebody else changed since is left alone.
local function clear()
  if not mine then return end
  local now = current()
  if now == mine or now == false then set(0) end
  mine = nil
end

-- Roster, combat, zone or my drink buff changed.
function Mark.Update()
  local want = wanted()
  if not want then
    dismissed = false
    return clear()
  end
  if mine or dismissed or Mark.works == false then return end
  -- A marker someone else gave me stays.
  if current() then return end
  local index = ns.Settings().button.markIcon
  if set(index) then
    mine, Mark.works = index, true
    -- The call can be accepted and still do nothing (a protected action is dropped without
    -- an error). Look a second later: if the game says I have no marker, it didn't take.
    C_Timer.After(1, function()
      if mine and current() == nil and wanted() then
        mine, Mark.works = nil, false
        ns.Print(ns.L.MARK_REFUSED)
      end
    end)
  else
    Mark.works = false
    ns.Print(ns.L.MARK_REFUSED)
  end
end

-- The "ready" click: the marker comes off now and stays off until the next drink.
function Mark.Dismiss()
  if not mine then return end
  dismissed = true
  clear()
end
