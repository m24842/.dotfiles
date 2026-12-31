-- Config reload
rex.bind("cmd+alt+r", "client.config.reload")

-- Session management
rex.bind("cmd+shift+backspace", "session.close")
rex.bind("cmd+shift+r", "session.rename")

-- Session navigation
rex.bind("cmd+shift+k", "session.switch")
rex.unbind("cmd+k")

-- Pane navigation
rex.bind("cmd+shift+left", "pane.focus.left")
rex.bind("cmd+shift+right", "pane.focus.right")
rex.bind("cmd+shift+up", "pane.focus.up")
rex.bind("cmd+shift+down", "pane.focus.down")

-- Pane split
rex.bind("cmd+shift+\\>left", "pane.split.left")
rex.bind("cmd+shift+\\>right", "pane.split.right")
rex.bind("cmd+shift+\\>up", "pane.split.up")
rex.bind("cmd+shift+\\>down", "pane.split.down")

-- Pane resize
rex.bind("alt+shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("alt+shift+l", "pane.resize", { amount = 2, direction = "right" })
rex.bind("alt+shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("alt+shift+j", "pane.resize", { amount = 2, direction = "down" })

-- Unbind sidebar toggle (conflicts with Nvim file explorer toggle)
rex.unbind("cmd+/")

