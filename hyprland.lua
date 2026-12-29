------------------
---- MONITORS ----
------------------

hl.monitor({ -- fetch monitor name via the `hyprctl monitors` command
  output   = "", -- monitor label [example:DP-1]
  mode     = "preferred", -- reselution [example:1920x1080@120]
  position = "auto",
  scale    = "auto", -- if you want bigger UI change that [example:1.67]
})


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty" -- terminal
local fileManager = "yazi" -- file manager
local menu        = "fuzzel" -- app menu
local browser     = "zen-browser" -- browser


-------------------
---- AUTOSTART ----
-------------------


hl.on("hyprland.start", function()
  --   hl.exec_cmd(terminal)
  hl.exec_cmd("awww-daemon") -- wallpaper daemon 
  hl.exec_cmd("waybar") -- waybar
  end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------


hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("AWWW_TRANSITION", "none")


-----------------------
---- LOOK AND FEEL ----
-----------------------


hl.config({ -- gaps between windows/screen borders
  general = {
    gaps_in          = 3,
    gaps_out         = 5,

    border_size      = 0, -- the border around windows

    col              = {
      active_border   = "rgba(ffffffff)", -- color of borders
      inactive_border = "rgba(0, 0, 0, 0)",
    },

    -- enabeling this makes you able to resize windows by pulling the borders
    resize_on_border = false,

    -- visit the hyprland wiki if you're intrested in that
    allow_tearing    = false,

    layout           = "dwindle",
  },

  decoration = { -- round corners
    rounding         = 7, --  0 for sharp corners
    rounding_power   = 3,

    -- dont change that
    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    -- shadows around windows
    shadow           = {
      enabled      = false,
      range        = 4,
      render_power = 3,
      color        = 0xee1a1a1a,
    },

    blur             = { -- blur
      enabled  = true, --set to false for no blur
        new_optimizations = true,
        brightness = 1.18,
        size     = 10,
      passes   = 4,
        contrast = 1.15,
      },
  },

  animations = {
    enabled = true,
  },
})

--------------------
---- ANIMATIONS ----
--------------------


-- x1=how long it takes to move more is slower start
-- y1=how fast the push is more is stronger push
-- x2=how slow it travels more is later slower
-- y2=how far it travels

-- hl.curve("name", { type = "bezier", points = { {X1, Y1}, {X2, Y2}, } })

-- mass=how far it bounces
-- damping=how long it bounces for
-- stiffness= how fast it bounses

-- hl.curve("name", { type = "spring", mass = 0.51-2, stiffness 0.51-1000, damping = 0.51-100 })

-- leaf means option -- styles: slide=slide from/to left/right,popin=starts growing from preferred size to 100%

hl.curve("slowovershoot", { type = "bezier", points = { { 0.05, 0.9 },{ 0.05 , 1.1 } } })
hl.curve("overshoot", { type= bezier", points = { { 0.3 , 0.9 },{ 0.3 , 1.1 } } })
hl.curve("smooth", { type = "bezier", points = { { 0.6, 0.7 },{ 0.35, 1 } } })
hl.curve("default", { type = "bezier", points = { { 0, 0 },{ 1, 1 } } })
hl.curve("slowstart", { type = "bezier", points = { { 0.75, 0.25},{ 0.6, 0} } })
hl.curve("slowend", { type = "bezier", points = { { 0, 0.4 },{ 0, 1} } })

-- springs
hl.curve("ver", { type = "spring", mass = 1.1, stiffness = 80, damping = 17 })

-- animations
hl.animation({ leaf = "border",        enabled = false,  speed = 5.4, bezier = "smooth" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4, bezier = "smooth", style = "slide" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 4, bezier = "smooth" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3, bezier = "smooth" })
hl.animation({ leaf = "fadeIn",	       enabled = false,  speed = 4, bezier = "smooth" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.88, bezier = "smooth" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "smooth" })


hl.config({
  dwindle = {
    preserve_split = true, -- You probably want this
  },
})


hl.config({
  master = {
    new_status = "master",
  },
})


hl.config({
  scrolling = {
    fullscreen_on_one_column = true,
  },
})

----------------
----  MISC  ----
----------------

hl.config({
  misc = {
    force_default_wallpaper = 1,
    disable_hyprland_logo   = false,
  },
})


---------------
---- INPUT ----
---------------

hl.config({
  input = {
    kb_layout    = "us", -- add languages here for them to be availble on the keyboard
    kb_variant   = "",
    kb_model     = "",
    kb_options   = "grp:alt_shift_toggle", -- alt shift language switch
    kb_rules     = "",

    follow_mouse = 1,

    sensitivity  = 0, -- mouse speed,0 default less is slower more is faster [example: -0.4]

    touchpad     = {
      natural_scroll = true, -- if scrolling is weird set as false
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace"
})


hl.device({
  name        = "epic-mouse-v1",
  sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("kitty -e yazi")) -- replace 'kitty' with your preferred file manager
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })) -- fullscreen
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("grim"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------


local suppressMaximizeRule = hl.window_rule({
  -- Ignore maximize requests from all apps. You'll probably like this.
  name           = "suppress-maximize-events",
  match          = { class = ".*" },

  suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
  -- Fix some dragging issues with XWayland
  name     = "fix-xwayland-drags",
  match    = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },

  no_focus = true,
})


hl.window_rule({
  name  = "move-hyprland-run",
  match = { class = "hyprland-run" },

  move  = "20 monitor_h-120",
  float = true,
})
