(require (prefix-in helix. "helix/commands.scm"))
(require (prefix-in helix.static. "helix/static.scm"))
(require "helix/configuration.scm")

(require "wakatime.hx/wakatime.scm")

(helix.theme "catppuccin_mocha")
(color-modes #t)
(rainbow-brackets #t)

(require (only-in "helix/ext.scm" evalp eval-buffer))

(define-lsp "steel-language-server" (command "steel-language-server") (args '()))
(define-language "scheme"
                 (formatter (command "raco") (args '("fmt" "-i")))
                 (auto-format #true)
                 (language-servers '("steel-language-server")))

(cursor-shape #:normal 'block #:select 'underline #:insert 'bar)

(register-wakatime)
