hl.monitor({
   output = "eDP-1",
   mode = "1920x1080@60",
   position = "0x0",
   scale = "1.25",
   vrr = 1,
   supports_hdr = 1,
})

hl.monitor({
   output = "",
   mode = "preferred",
   position = "auto",
   scale = 1,
   mirror = "eDP-1",
})

hl.on("hyprland.start", function()
   hl.exec_cmd("runapp -- waybar")
   hl.exec_cmd("runapp -- awww-daemon")
   hl.exec_cmd("runapp -- kanata --cfg ~/.config/kanata/config.kbd")
   hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 20")
end)

hl.config({
   general = {
      gaps_in = 5,
      gaps_out = 10,
      border_size = 2,
      col = {
         active_border = "rgb(6e94b2)",
         inactive_border = "rgb(606079)",
      },
      allow_tearing = true,
      layout = "dwindle",
   },

   cursor = {
      no_hardware_cursors = true,
   },

   decoration = {
      rounding = 8,
      rounding_power = 2,

      active_opacity = 1.0,
      inactive_opacity = 1.0,

      shadow = {
         enabled = false,
         range = 4,
         render_power = 3,
         color = 0xee1a1a1a,
      },

      blur = {
         enabled = false,
         size = 3,
         passes = 1,
         vibrancy = 0.1696,
      },
   },

   animations = {
      enabled = false,
   },

   ecosystem = {
      no_update_news = true,
      no_donation_nag = true,
   },
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 1.79, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 1.1, spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 2.72, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

hl.config({
   dwindle = {
      preserve_split = true,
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

hl.config({
   misc = {
      force_default_wallpaper = 1,
      disable_hyprland_logo = true,
      disable_splash_rendering = true,
      middle_click_paste = false,
      vrr = 1,
   },
})

hl.config({
   input = {
      kb_layout = "us, ru",
      kb_variant = "",
      kb_model = "",
      kb_options = "grp:win_space_toggle",
      kb_rules = "",
      follow_mouse = 1,
      force_no_accel = true,
      sensitivity = -0.8,
      touchpad = {
         natural_scroll = true,
      },
   },
})

hl.gesture({
   fingers = 3,
   direction = "horizontal",
   action = "workspace",
})

local mainMod = "SUPER"

hl.bind("Print", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]]))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("runapp -- thunar"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("runapp -- foot"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("dash ~/.config/hypr/scripts/rofi-launcher.sh"))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
   local key = i % 10
   hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
   hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind("ALT + K", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("ALT + J", hl.dsp.focus({ workspace = "e+1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
   "XF86AudioRaiseVolume",
   hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
   { locked = true, repeating = true }
)
hl.bind(
   "XF86AudioLowerVolume",
   hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
   { locked = true, repeating = true }
)
hl.bind(
   "XF86AudioMute",
   hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
   { locked = true, repeating = true }
)

hl.bind(
   "XF86AudioMicMute",
   hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
   { locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.window_rule({
   name = "suppress-maximize-events",
   match = { class = ".*" },
   suppress_event = "maximize",
})

hl.window_rule({
   name = "fix-xwayland-drags",
   no_focus = true,
   match = {
      class = "^$",
      title = "^$",
      xwayland = true,
      float = true,
      fullscreen = false,
      pin = false,
   },
})

hl.layer_rule({
   match = { namespace = "selection" },
   no_anim = true,
})
