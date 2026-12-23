(require "helix/keymaps.scm")

(require "grove/grove.scm")
(require "helix-file-watcher/file-watcher.scm")
(require "oil/oil.scm")

(grove-start!
  #:side 'right
  #:width 24)

(oil-configure! #t #t)
(define oil-keymaps
  (hash
    "normal" (hash
      "-" ":oil-up"
      "I" ":oil-toggle-git-ignored"
      "X" ":oil-cut"
      "h" ":oil-toggle-hidden"
      "p" ":oil-paste"
      "q" ":oil-close"
      "ret" ":oil-enter"
      "w" ":oil-save"
      "y" ":oil-yank")))
(define all-keymaps (deep-copy-global-keybindings))
(merge-keybindings all-keymaps oil-keymaps)
(set-global-buffer-or-extension-keymap (hash OIL-BUFFER-NAME all-keymaps))

(spawn-watcher)
