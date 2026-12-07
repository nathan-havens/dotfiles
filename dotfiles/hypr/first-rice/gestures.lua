------------------
---- Gestures ----
------------------

-- Documentation at https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/

-- Switch workspaces
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.gesture({
  fingers = 3,
  direction = "up",
  action = function()
    hl.notification.create({ text = "I just swiped on my trackpad!", timeout = 5000, icon = "ok" })
  end
})