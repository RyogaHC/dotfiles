(require 'package)

(add-to-list 'package-archives '("melpa" . "http://melpa.org/packages/") t)
(add-to-list 'package-archives '("org" . "http://orgmode.org/elpa/") t)

(setq use-package-always-ensure t
      use-package-expand-minimally t
      use-package-compute-statistics t)

(when (require 'warnings nil t)
  (add-to-list 'warning-suppress-log-types '(files missing-lexbind-cookie)))

 (use-package dimmer
   :config
   (dimmer-configure-which-key)
   (dimmer-configure-helm)
   (dimmer-mode t))

(use-package elfeed)

(use-package rainbow-delimiters
  :init
  (add-hook 'prog-mode-hook #'rainbow-delimiters-mode))

(use-package meow
  :init
  (require 'meow)
  (defun meow-setup ()
    (setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)
    (meow-motion-define-key
     '("j" . meow-next)
     '("k" . meow-prev)
     '("" . ignore))
    (meow-leader-define-key
     ;; Use SPC (0-9) for digit arguments.
     '("1" . meow-digit-argument)
     '("2" . meow-digit-argument)
     '("3" . meow-digit-argument)
     '("4" . meow-digit-argument)
     '("5" . meow-digit-argument)
     '("6" . meow-digit-argument)
     '("7" . meow-digit-argument)
     '("8" . meow-digit-argument)
     '("9" . meow-digit-argument)
     '("0" . meow-digit-argument)
     '("/" . meow-keypad-describe-key)
     '("?" . meow-cheatsheet))
    (meow-normal-define-key
     '("0" . meow-expand-0)
     '("9" . meow-expand-9)
     '("8" . meow-expand-8)
     '("7" . meow-expand-7)
     '("6" . meow-expand-6)
     '("5" . meow-expand-5)
     '("4" . meow-expand-4)
     '("3" . meow-expand-3)
     '("2" . meow-expand-2)
     '("1" . meow-expand-1)
     '("-" . negative-argument)
     '(";" . meow-reverse)
     '("," . meow-inner-of-thing)
     '("." . meow-bounds-of-thing)
     '("[" . meow-beginning-of-thing)
     '("]" . meow-end-of-thing)
     '("a" . meow-append)
     '("A" . meow-open-below)
     '("b" . meow-back-word)
     '("B" . meow-back-symbol)
     '("c" . meow-change)
     '("d" . meow-delete)
     '("D" . meow-backward-delete)
     '("e" . meow-next-word)
     '("E" . meow-next-symbol)
     '("f" . meow-find)
     '("g" . meow-cancel-selection)
     '("G" . meow-grab)
     '("h" . meow-left)
     '("H" . meow-left-expand)
     '("i" . meow-insert)
     '("I" . meow-open-above)
     '("j" . meow-next)
     '("J" . meow-next-expand)
     '("k" . meow-prev)
     '("K" . meow-prev-expand)
     '("l" . meow-right)
     '("L" . meow-right-expand)
     '("m" . meow-join)
     '("n" . meow-search)
     '("o" . meow-block)
     '("O" . meow-to-block)
     '("p" . meow-yank)
     '("q" . meow-quit)
     '("Q" . meow-goto-line)
     '("r" . meow-replace)
     '("R" . meow-swap-grab)
     '("s" . meow-kill)
     '("t" . meow-till)
     '("u" . meow-undo)
     '("U" . meow-uno-in-selection)
     '("v" . meow-visit)
     '("w" . meow-mark-word)
     '("W" . meow-mark-symbol)
     '("x" . meow-line)
     '("X" . meow-goto-line)
     '("y" . meow-save)
     '("Y" . meow-sync-grab)
     '("z" . meow-pop-selection)
     '("'" . repeat)
     '("<escape>" . ignore)))

  :config
  (meow-setup)
  (meow-global-mode 1))

;; Evil 本体
;; (use-package evil
;;   :init
;;   (setq evil-want-C-u-scroll t) ;; C-u で上にスクロール
;;   (setq evil-want-C-i-jump t) ;; C-i を jump forward にする（通常は tab に取られる
;;   (setq evil-undo-system 'undo-redo) ;; Emacs 28以降で追加された新しいundo機構
;;   (setq evil-want-integration t)     ;; 特定のEmacsパッケージと連携
;;   (setq evil-want-keybinding nil) ;; evil-collectionと併用する場合は必ずnil
;;   :config
;;   (evil-mode 1))
;; 
;; ;; Evil-collection：他のEmacsパッケージもVim風操作に
;; (use-package evil-collection
;;   :after evil
;;   :config
;;   (evil-collection-init))
;; 
;; ;; Vim風キーバインドを定義しやすくする（任意）
;; (use-package general
;;   :config
;;   (general-evil-setup))
;; 
;; ;; Vimのsurround操作（"ds", "cs", "ys" 等）
;; (use-package evil-surround
;;   :config
;;   (global-evil-surround-mode 1))
;; 
;; ;; Vimのコメント操作（gccなど）
;; (use-package evil-commentary
;;   :config
;;   (evil-commentary-mode))
;; 
;; ;; Vimの交換（gxなど）やURLオープン（便利）
;; (use-package evil-exchange
;;   :config
;;   (evil-exchange-install))
;; 
;; (use-package better-jumper
;;   :init
;;   (better-jumper-mode +1))
;; 
;; ;; evilのジャンプリストに better-jumper を統合
;; (use-package evil
;;   :config
;;   (define-key evil-motion-state-map (kbd "C-o") #'better-jumper-jump-backward)
;;   (define-key evil-motion-state-map (kbd "C-i") #'better-jumper-jump-forward))
;; 
;; ;; よりVimっぽくしたい場合の追加（任意）
;; (use-package evil-numbers) ;; C-a / C-xでインクリメント・デクリメント
;; 
;; (use-package evil-org
;;   :after org
;;   :hook (org-mode . evil-org-mode)
;;   :config
;;   (require 'evil-org-agenda)
;;   (evil-org-agenda-set-keys))


(use-package paredit
  :config
  (autoload 'enable-paredit-mode "paredit" "Turn on pseudo-structural editing of Lisp code." t)
  (add-hook 'emacs-lisp-mode-hook       #'enable-paredit-mode)
  (add-hook 'eval-expression-minibuffer-setup-hook #'enable-paredit-mode)
  (add-hook 'ielm-mode-hook             #'enable-paredit-mode)
  (add-hook 'lisp-mode-hook             #'enable-paredit-mode)
  (add-hook 'lisp-interaction-mode-hook #'enable-paredit-mode)
  (add-hook 'scheme-mode-hook           #'enable-paredit-mode))

(use-package doom-themes
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  (load-theme 'doom-one t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

(use-package company
  :config
  (global-company-mode))

(use-package ddskk
  :config
  (setq default-input-method "japanese-skk"))
					;(setq skk-use-act t))
(use-package nerd-icons
  ;; :custom
  ;; The Nerd Font you want to use in GUI
  ;; "Symbols Nerd Font Mono" is the default and is recommended
  ;; but you can use any other Nerd Font if you want
  ;; (nerd-icons-font-family "Symbols Nerd Font Mono")
  )

(use-package doom-modeline
  :init (doom-modeline-mode 1))

(use-package lsp-mode)

;; (use-package lsp-java)
;; (add-hook 'java-mode-hook #'lsp)
;; 
;; (use-package lsp-nix
;;   :after (lsp-mode)
;;   :demand t
;;   :custom
;;   (lsp-nix-nil-formatter ["nixfmt"]))
;; 
;; (use-package nix-mode
;;   :hook (nix-mode . lsp-deferred))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(elfeed-feeds
   '("https://www.reddit.com/r/biology/.rss"
     "https://www.reddit.com/r/technology/.rss"
     "https://www.reddit.com/r/science/.rss"))
 '(package-selected-packages
   '(better-jumper company ddskk doom-modeline elfeed evil-collection
		   evil-commentary evil-exchange evil-numbers evil-org
		   evil-surround general lean4-mode lsp-java meow
		   modus-themes nix-mode paredit))
 '(package-vc-selected-packages
   '((lean4-mode :url
		 "https://github.com/leanprover-community/lean4-mode.git"))))

;; (random t)

;; (defun generate-random (keta)
;;   (+ (random (* 9 (expt 10 (- keta 1)))) (expt 10 (- keta 1))))
;; 
;; (defun anzan (keta kaisu second)
;;   (interactive "n桁数:\nn回数:\nn表示時間:(s/number)")
;;   (let* ((random-list (mapcar 'generate-random (make-list kaisu keta)))
;; 	 (sum (apply '+ random-list)))
;;     (message "")
;;     (sit-for 1)
;;     (dolist (random-number random-list)
;;       (message (int-to-string random-number))
;;       (sit-for second)
;;       (message "")
;;       (sit-for 0.05))
;;     (if (= (read-number "答え:") sum)
;; 	(message "正解")
;;       (message (format "不正解だ。練習したまえ。(正解は「%d」)" sum)))))
;; 
;; (defun anzan-loop (keta kaisu second)
;;   (interactive "n桁数:\nn回数:\nn表示時間:(s/number)")
;;   (anzan keta kaisu second)
;;   (read-char)
;;   (anzan-loop keta kaisu second))
;; 
;; (defun generate-random-signed (keta)
;;   (* (generate-random keta) (if (zerop (random 2)) 1 -1)))
;; 
;; (defun anzan2 (keta kaisu)
;;   (interactive "n桁数:\nn回数:")
;;   (let* ((random-list (mapcar 'generate-random (make-list kaisu keta)))
;; 	 (sum (apply '+ random-list))
;; 	 (buf (get-buffer-create "This is a pen.")))
;;     (switch-to-buffer buf)
;;     (erase-buffer)
;;     (dolist (random-number random-list)
;;       (insert (format "%d\n" random-number)))
;;     (if (= (read-number "答え:") sum)
;; 	(message "正解")
;;       (message (format "不正解だ。練習したまえ。(正解は「%d」)" sum)))))
;; 
;; (defun anzan2-loop (keta kaisu)
;;   (interactive "n桁数:\nn回数:")
;;   (anzan2 keta kaisu)
;;   (read-char)
;;   (anzan2-loop keta kaisu))

;; (defun digits-of (num)
;;   "整数 NUM を各桁の数字のリストに変換する。
;; 負の数の場合も正の桁のリストを返す。"
;;   (mapcar #'string-to-number
;;           (split-string (number-to-string (abs num)) "" t)))
;; 
;; (defun convert-number-to-soroban (number)
;;   (let ((a (reverse (digits-of number))))
;;     ))

;; (defun log-words-read-to-csv ()
;;   "Count words in the current buffer and log them with the date to a CSV file."
;;   (interactive)
;;   (let* ((words (count-words (point-min) (point-max)))
;;          (date (format-time-string "%Y/%m/%d"))
;;          (log-line (format "%d, %s\n" words date))
;;          (log-file "~/org/word-reading-log.csv")) ; You can change the file path here
;;     (with-temp-buffer
;;       (insert log-line)
;;       (append-to-file (point-min) (point-max) log-file))
;;     (message "Logged %d words read on %s" words date)))

;; (global-set-key (kbd "C-c w") 'log-words-read-to-csv)

(use-package dash)
(use-package magit-section)

(use-package lean4-mode
  :commands lean4-mode
  :vc (:url "https://github.com/leanprover-community/lean4-mode.git"
       :rev :last-release
       ))

(define-key input-decode-map [?\C-\[] [escape])

(setq inhibit-startup-screen t)
(setq browse-url-browser-function 'eww-browse-url)
(global-display-line-numbers-mode 1)
(electric-pair-mode 1)
(display-time-mode 1)
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

