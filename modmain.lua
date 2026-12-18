GLOBAL.setmetatable(env, { __index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end })

local ENABLE_MOD = GetModConfigData("enable_mod")
local ANNOUNCE_SHRINK = GetModConfigData("announce_shrink")
local BROADCAST_STYLE = GetModConfigData("broadcast_style")
local LANGUAGE = GetModConfigData("language")
local INITIAL_DAY_TIME = GetModConfigData("initial_day_time")
local MIN_DAY_TIME = GetModConfigData("min_day_time")
local MIN_SHRINK = GetModConfigData("min_shrink")
local MAX_SHRINK = GetModConfigData("max_shrink")
local ALLOW_SURFACE = GetModConfigData("allow_surface")
local ALLOW_CAVE = GetModConfigData("allow_cave")
local ENABLE_SUDDEN_DEATH = GetModConfigData("enable_sudden_death")
local SUDDEN_DEATH_DAY = GetModConfigData("sudden_death_day")
local SUDDEN_DEATH_KILL = GetModConfigData("sudden_death_kill")
local SUDDEN_DEATH_ANNOUNCE = GetModConfigData("sudden_death_announce")
local SHOW_REMAINING = GetModConfigData("show_remaining")

if not ENABLE_MOD then
    return
end

local STYLE_PREFIX = {
    simple = "",
    beautiful = "【每日缩时】",
    elegant = "◆ ",
    solemn = "!! ",
}
local PREFIX = STYLE_PREFIX[BROADCAST_STYLE] or ""

local MSG = {
    zh = {
        shrink = "今天的时间缩短了 %d 秒，当前一天时长为 %d 秒（%d分%d秒）。",
        no_shrink = "今天的时间已到达最低限制 %d 秒，无法继续缩短。",
        death_announce = "%d天已至，岁月走到了尽头。你是否愿意结束这一切并回归自然？",
        death_say = "36500天已至，是否结束这一切并回归自然？",
    },
    en = {
        shrink = "Today's time shrank by %d seconds. Current day length: %d seconds (%dm %ds).",
        no_shrink = "Today's time has reached the minimum limit of %d seconds and cannot shrink further.",
        death_announce = "%d days have passed, and time has reached its end. Will you end all this and return to nature?",
        death_say = "36500 days have passed. Will you end all this and return to nature?",
    },
}

local L = MSG[LANGUAGE] or MSG.zh

local current_day_length = INITIAL_DAY_TIME
local last_cycles = -1
local sudden_death_triggered = false

local function WorldAllowed()
    if TheWorld == nil then
        return false
    end
    if TheWorld:HasTag("cave") then
        return ALLOW_CAVE
    end
    return ALLOW_SURFACE
end

local function SetClockTotalTime(t)
    if TheWorld ~= nil and TheWorld.components ~= nil and TheWorld.components.clock ~= nil then
        TheWorld.components.clock.totaltime = t
    end
end

local function Announce(text)
    if TheNet ~= nil and TheNet.Announce ~= nil then
        TheNet:Announce(PREFIX .. text)
    end
end

local function FormatTime(sec)
    local m = math.floor(sec / 60)
    local s = math.floor(sec % 60)
    return m, s
end

local function TriggerSuddenDeath(cycles)
    if sudden_death_triggered then
        return
    end
    sudden_death_triggered = true

    if SUDDEN_DEATH_ANNOUNCE then
        Announce(string.format(L.death_announce, cycles))
    end

    for _, player in ipairs(AllPlayers) do
        if player ~= nil and player:IsValid() then
            if player.components.talker ~= nil then
                player.components.talker:Say(L.death_say)
            end
            if SUDDEN_DEATH_KILL and player.components.health ~= nil and not player.components.health:IsDead() then
                player.components.health:Kill()
            end
        end
    end
end

local function ShrinkOneDay(cycles)
    if current_day_length <= MIN_DAY_TIME then
        if ANNOUNCE_SHRINK then
            Announce(string.format(L.no_shrink, MIN_DAY_TIME))
        end
        return
    end

    local min_s = math.min(MIN_SHRINK, MAX_SHRINK)
    local max_s = math.max(MIN_SHRINK, MAX_SHRINK)
    local shrink = math.random(min_s, max_s)
    local old_len = current_day_length
    local new_len = math.max(MIN_DAY_TIME, old_len - shrink)
    local actual_shrink = old_len - new_len

    current_day_length = new_len
    SetClockTotalTime(current_day_length)

    if actual_shrink > 0 then
        local m, s = FormatTime(current_day_length)
        if ANNOUNCE_SHRINK then
            Announce(string.format(L.shrink, actual_shrink, current_day_length, m, s))
        end
        if SHOW_REMAINING then
            for _, player in ipairs(AllPlayers) do
                if player ~= nil and player:IsValid() and player.components.talker ~= nil then
                    player.components.talker:Say(string.format(L.shrink, actual_shrink, current_day_length, m, s))
                end
            end
        end
    else
        if ANNOUNCE_SHRINK then
            Announce(string.format(L.no_shrink, MIN_DAY_TIME))
        end
    end

    if ENABLE_SUDDEN_DEATH and cycles >= SUDDEN_DEATH_DAY then
        TriggerSuddenDeath(cycles)
    end
end

AddSimPostInit(function()
    if not TheWorld.ismastersim then
        return
    end

    if not WorldAllowed() then
        return
    end

    current_day_length = math.max(MIN_DAY_TIME, INITIAL_DAY_TIME)
    SetClockTotalTime(current_day_length)

    if TheWorld.state ~= nil then
        last_cycles = TheWorld.state.cycles or 0
        if ENABLE_SUDDEN_DEATH and last_cycles >= SUDDEN_DEATH_DAY then
            TriggerSuddenDeath(last_cycles)
        end
    end

    TheWorld:ListenForEvent("newday", function()
        if not WorldAllowed() then
            return
        end
        local cycles = 0
        if TheWorld.state ~= nil and TheWorld.state.cycles ~= nil then
            cycles = TheWorld.state.cycles
        end
        if cycles ~= last_cycles then
            last_cycles = cycles
            ShrinkOneDay(cycles)
        end
    end)

    TheWorld:DoPeriodicTask(5, function()
        if not WorldAllowed() then
            return
        end
        local cycles = 0
        if TheWorld.state ~= nil and TheWorld.state.cycles ~= nil then
            cycles = TheWorld.state.cycles
        end
        if cycles ~= last_cycles then
            last_cycles = cycles
            ShrinkOneDay(cycles)
        end
    end)
end)