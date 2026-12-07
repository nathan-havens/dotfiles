--------------------
---- Auto Start ----
--------------------

-- Documentation at https://wiki.hypr.land/Configuring/Basics/Autostart/

require("first-rice.programs")

hl.on("hyprland.start", function ()
   -- hl.exec_cmd("kitty fetch") -- Start the kitty terminal when hyprland starts
   hl.exec_cmd("dbus-update-activation-environment DISPLAY XAUTHORITY WAYLAND_DISPLAY")
   hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
   hl.exec_cmd("awww-daemon") -- Start the wallpaper engine
   hl.exec_cmd("bash /home/fish/.config/awww/randomize.sh /home/fish/wallpapers/") -- Start the random wallpaper script
   hl.exec_cmd("dunst") -- Start the notification daemon
   hl.exec_cmd("hypridle") -- Start the idle daemon
 end)
