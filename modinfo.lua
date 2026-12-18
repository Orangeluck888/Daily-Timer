local function GetLanguage()
    return locale ~= nil and locale or "zh"
end

local is_chinese = GetLanguage():find("zh") ~= nil
local MOD_VERSION = "1.0.0"

name = is_chinese and "每日缩时" or "Daily Time Shrink"
description = is_chinese and [[
随着岁数越过越近，威尔逊发现了日子越活越短了。
温蒂低头看着先辈的坟墓唉声地说：时间如流水，姐姐...我也马上来了。

现在开始，每过一天，一天的时间会降低，随机在1秒-1分钟，会公告今天的时间缩短了多久，从默认的8分钟一天直到最低的1分钟一天就不会再低。

有一个突然暴毙的自定义选项，当36500天过后，玩家会突然死亡且会提醒你是否结束这一切并回归自然？。
版本: ]]..MOD_VERSION..[[
]] or [[
As time passes, Wilson realizes that days are getting shorter and shorter.
Wendy looks down at the graves of her ancestors and sighs: Time flows like water, sister... I am coming soon too.

From now on, every day passes, the length of a day decreases randomly by 1 second to 1 minute. It will announce how much today's time has shortened, from the default 8-minute day until the minimum 1-minute day, and it will not go lower.

There is a custom option for sudden death. After 36500 days, players will suddenly die and be reminded whether to end all this and return to nature.
Version: ]]..MOD_VERSION..[[
]]

author = "橙 Orange"
version = MOD_VERSION

forumthread = ""
api_version = 10

dst_compatible = true
dont_starve_compatible = false
reign_of_giants_compatible = false

all_clients_require_mod = true
client_only_mod = false

icon_atlas = "preview.xml"
icon = "preview.tex"

server_filter_tags = {"每日缩时", "Daily Time Shrink", "橙", "Orange"}

local function Title(title)
    return {
        name = title,
        hover = "",
        options = {{description = "", data = 0}},
        default = 0,
    }
end

local labels = {
    basic = is_chinese and "[■■■■■■■■■■] 基础设置" or "[■■■■■■■■■■] Basic Settings",
    enable_mod = is_chinese and "启用每日缩时" or "Enable Daily Time Shrink",
    enable_mod_hover = is_chinese and "是否启用本模组的每日缩时功能" or "Whether to enable daily time shrink",
    announce_shrink = is_chinese and "公告缩时" or "Announce Shrink",
    announce_shrink_hover = is_chinese and "每天缩时后是否全服公告" or "Announce to the server after daily shrink",
    broadcast_style = is_chinese and "公告风格" or "Broadcast Style",
    broadcast_style_hover = is_chinese and "选择公告前缀风格" or "Choose broadcast prefix style",
    language = is_chinese and "提示语言" or "Message Language",
    language_hover = is_chinese and "选择游戏内提示语言" or "Choose in-game message language",

    shrink = is_chinese and "[■■■■■■■□□□] 缩时设置" or "[■■■■■■■□□□] Shrink Settings",
    initial_day_time = is_chinese and "初始一天时长" or "Initial Day Length",
    initial_day_time_hover = is_chinese and "开局第一天的总时长（秒）" or "Total length of the first day (seconds)",
    min_day_time = is_chinese and "最低一天时长" or "Minimum Day Length",
    min_day_time_hover = is_chinese and "一天时长不会再低于此值（秒）" or "Day length will not go below this value (seconds)",
    min_shrink = is_chinese and "每日最小缩短" or "Min Daily Shrink",
    min_shrink_hover = is_chinese and "每天随机缩短的最小秒数" or "Minimum seconds shortened per day",
    max_shrink = is_chinese and "每日最大缩短" or "Max Daily Shrink",
    max_shrink_hover = is_chinese and "每天随机缩短的最大秒数" or "Maximum seconds shortened per day",
    sec_n = function(n) return is_chinese and (n.."秒") or (n.."s") end,
    min_n = function(n) return is_chinese and (n.."分钟") or (n.." min") end,

    world = is_chinese and "[■■■■■□□□□□] 世界限制" or "[■■■■■□□□□□] World Restrictions",
    allow_surface = is_chinese and "允许地面世界" or "Allow Surface",
    allow_surface_hover = is_chinese and "是否在地面世界生效" or "Apply in surface world",
    allow_cave = is_chinese and "允许洞穴世界" or "Allow Cave",
    allow_cave_hover = is_chinese and "是否在洞穴世界生效" or "Apply in cave world",

    death = is_chinese and "[■■■■■■■■□□] 突然暴毙设置" or "[■■■■■■■■□□] Sudden Death Settings",
    enable_sudden_death = is_chinese and "启用突然暴毙" or "Enable Sudden Death",
    enable_sudden_death_hover = is_chinese and "达到指定天数后触发突然暴毙" or "Trigger sudden death after reaching the specified day",
    sudden_death_day = is_chinese and "暴毙触发天数" or "Sudden Death Day",
    sudden_death_day_hover = is_chinese and "达到该天数后触发突然暴毙与回归自然提醒" or "Trigger sudden death and return-to-nature reminder at this day",
    sudden_death_kill = is_chinese and "暴毙时杀死玩家" or "Kill Players On Sudden Death",
    sudden_death_kill_hover = is_chinese and "触发时是否直接杀死所有玩家" or "Whether to kill all players when triggered",
    sudden_death_announce = is_chinese and "暴毙时全服提醒" or "Announce Sudden Death",
    sudden_death_announce_hover = is_chinese and "触发时是否向全服发送提醒" or "Whether to announce to the server when triggered",
    days_n = function(n) return is_chinese and (n.."天") or (n.." days") end,

    feedback = is_chinese and "[■■■■□□□□□□] 反馈设置" or "[■■■■□□□□□□] Feedback Settings",
    show_remaining = is_chinese and "显示当前一天时长" or "Show Current Day Length",
    show_remaining_hover = is_chinese and "每日缩时后提示当前一天剩余总时长" or "Show current total day length after shrink",

    enable = is_chinese and "启用" or "Enable",
    disable = is_chinese and "禁用" or "Disable",

    style_simple = is_chinese and "简约" or "Simple",
    style_beautiful = is_chinese and "美观" or "Beautiful",
    style_elegant = is_chinese and "大方" or "Elegant",
    style_solemn = is_chinese and "庄重" or "Solemn",

    lang_zh = is_chinese and "中文" or "Chinese",
    lang_en = is_chinese and "英语" or "English",

    info = is_chinese and "[■■■■■■■■■■] 模组信息" or "[■■■■■■■■■■] Mod Info",

    -- ========== 模组信息 ==========
    version_info    = is_chinese and ("版本: "..MOD_VERSION) or ("Version: "..MOD_VERSION),
    author_info     = is_chinese and "作者：橙 Orange" or "Author: Orange",
    contact         = is_chinese and "Q群: 1042944194 欢迎交流。" or "QQ Group: 1042944194 Welcome!",
    thanks          = is_chinese and "感谢您的大力支持！" or "Thank you for your support!",
}

configuration_options = {
    Title(labels.basic),
    {
        name = "enable_mod",
        label = labels.enable_mod,
        hover = labels.enable_mod_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "announce_shrink",
        label = labels.announce_shrink,
        hover = labels.announce_shrink_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "broadcast_style",
        label = labels.broadcast_style,
        hover = labels.broadcast_style_hover,
        options = {
            {description = labels.style_simple, data = "simple"},
            {description = labels.style_beautiful, data = "beautiful"},
            {description = labels.style_elegant, data = "elegant"},
            {description = labels.style_solemn, data = "solemn"},
        },
        default = "simple",
    },
    {
        name = "language",
        label = labels.language,
        hover = labels.language_hover,
        options = {
            {description = labels.lang_zh, data = "zh"},
            {description = labels.lang_en, data = "en"},
        },
        default = "zh",
    },

    Title(""),
    Title(labels.shrink),
    {
        name = "initial_day_time",
        label = labels.initial_day_time,
        hover = labels.initial_day_time_hover,
        options = {
            {description = labels.min_n(8).." (480s)", data = 480},
            {description = labels.min_n(6).." (360s)", data = 360},
            {description = labels.min_n(4).." (240s)", data = 240},
            {description = labels.min_n(2).." (120s)", data = 120},
        },
        default = 480,
    },
    {
        name = "min_day_time",
        label = labels.min_day_time,
        hover = labels.min_day_time_hover,
        options = {
            {description = labels.min_n(1).." (60s)", data = 60},
            {description = labels.min_n(2).." (120s)", data = 120},
            {description = labels.min_n(3).." (180s)", data = 180},
        },
        default = 60,
    },
    {
        name = "min_shrink",
        label = labels.min_shrink,
        hover = labels.min_shrink_hover,
        options = {
            {description = labels.sec_n(1), data = 1},
            {description = labels.sec_n(5), data = 5},
            {description = labels.sec_n(10), data = 10},
            {description = labels.sec_n(15), data = 15},
            {description = labels.sec_n(30), data = 30},
        },
        default = 1,
    },
    {
        name = "max_shrink",
        label = labels.max_shrink,
        hover = labels.max_shrink_hover,
        options = {
            {description = labels.sec_n(30), data = 30},
            {description = labels.sec_n(60), data = 60},
            {description = labels.sec_n(90), data = 90},
            {description = labels.sec_n(120), data = 120},
        },
        default = 60,
    },

    Title(""),
    Title(labels.world),
    {
        name = "allow_surface",
        label = labels.allow_surface,
        hover = labels.allow_surface_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "allow_cave",
        label = labels.allow_cave,
        hover = labels.allow_cave_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },

    Title(""),
    Title(labels.death),
    {
        name = "enable_sudden_death",
        label = labels.enable_sudden_death,
        hover = labels.enable_sudden_death_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "sudden_death_day",
        label = labels.sudden_death_day,
        hover = labels.sudden_death_day_hover,
        options = {
            {description = labels.days_n(36500), data = 36500},
            {description = labels.days_n(10000), data = 10000},
            {description = labels.days_n(1000), data = 1000},
            {description = labels.days_n(365), data = 365},
            {description = labels.days_n(100), data = 100},
        },
        default = 36500,
    },
    {
        name = "sudden_death_kill",
        label = labels.sudden_death_kill,
        hover = labels.sudden_death_kill_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "sudden_death_announce",
        label = labels.sudden_death_announce,
        hover = labels.sudden_death_announce_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },

    Title(""),
    Title(labels.feedback),
    {
        name = "show_remaining",
        label = labels.show_remaining,
        hover = labels.show_remaining_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },

    Title(""),
    Title(labels.info),
    Title(labels.version_info),
    Title(labels.author_info),
    Title(labels.contact),
    Title(labels.thanks),
}