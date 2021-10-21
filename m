From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Thu, 21 Oct 2021 13:20:49 +0000
Message-ID: <142319.c948611133@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-948611133
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142319` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- remarkjs
- vimPlugins.coc-imselect

  1 package blacklisted:

- tests.writers

  9 packages failed to build:

- flexoptix-app
- hyperspace-cli
- imgbrd-grabber
- sage
- sageWithDoc
- teck-programmer
- timedoctor
- zerobin
- zigbee2mqtt

  146 packages built:

- airfield
- antora
- balanceofsatoshis
- base16-builder
- bat-extras.prettybat
- bitwarden-cli
- botamusique
- castnow
- commitizen
- commitlint
- create-cycle-app
- cryptpad
- deltachat-desktop
- discourse
- discourseAllPlugins
- elmPackages.create-elm-app
- elmPackages.elm-analyse
- elmPackages.elm-coverage
- elmPackages.elm-doc-preview
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-optimize-level-2
- elmPackages.elm-review
- elmPackages.elm-test
- elmPackages.elm-upgrade
- elmPackages.elm-verify-examples
- elmPackages.elm-xref
- emojione
- epgstation
- fast-cli
- flood
- fx
- google-clasp
- gtop
- hueadm
- image_optim
- imapnotify
- iosevka
- isso
- jellyfin
- jellyfin-web
- joplin
- ldgallery
- lessc
- lumo
- mastodon-bot
- matrix-appservice-irc
- matrix-appservice-slack
- mx-puppet-discord
- n8n
- nixui
- onlykey
- openmoji-black
- openmoji-color
- parity-ui
- pm2
- postcss-cli
- pscid
- pulp
- purescript-psa
- pyright
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- redoc-cli
- shepherd
- shout
- slack
- sloc
- spacegun
- styx
- teams
- teleprompter
- thelounge
- triton
- uchiwa
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-css
- vimPlugins.coc-diagnostic
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-python
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-tslint
- vimPlugins.coc-tslint-plugin
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- vimPlugins.markdown-preview-nvim
- vscode
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- whitebophir
- wring
- yaml-language-server
- ycmd
- zx
