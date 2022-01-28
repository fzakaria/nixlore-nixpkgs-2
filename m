From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 2.2.24 -> 2.3.6
Date: Fri, 28 Jan 2022 14:59:06 +0000
Message-ID: <156850.c1024302606@nixpkgs.nixlore.dev>
In-Reply-To: <156850@nixpkgs.nixlore.dev>
References: <156850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156850#issuecomment-1024302606
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review:

```
2 packages marked as broken and skipped:
libsForQt512.kde-gtk-config libsForQt514.kde-gtk-config

10 packages skipped:
burpsuite chromium chromiumBeta chromiumDev fast-cli oni2 puppeteer-cli reveal-md sharedown ungoogled-chromium

7 packages failed to build:
blightmud-tts ddar mpdcron python310Packages.gruut python310Packages.phonemizer showoff vulnix

242 packages built:
_3llo actionlint alttab anystyle-cli arcan.all-wrapped arcan.arcan arcan.arcan-wrapped arcan.durden-wrapped arcan.espeak arcan.pipeworld-wrapped arcan.prio-wrapped arcan.xarcan asciidoctor asciidoctor-with-extensions asmrepl astroid atinout automi
rror awesome bat-extras.batgrep bitbucket-server-cli blogc bluespec bpftrace brakeman btrbk bundix bundler bundler-audit bupstash cabal2nix cached-nix-shell cadre cargo-update castget cbor-diag ccache ccacheStdenv ccacheWrapper cddl cewl chefdk ci
nnamon.mint-themes code-server colorls compactor compass corundum cpcfs crate2nix credslayer crystal2nix cucumber danger-gitlab dasher dep2nix direwolf discourse discourseAllPlugins docker-sync doing drake drbd ejabberd ejson elixir_ls elm-github-
install esh fastlane flock fluentd foreman fpm fusuma geteltorito git-fame git-lfs gitaly github-backup github-changelog-generator gitlab gitlab-ee gitlab-triage gnvim go2nix gollum google-chrome google-chrome-beta google-chrome-dev gruut gruut-ip
a haka haste-client hfinger hiera-eyaml homesick html-proofer httplz hue-cli image_optim ipcalc iruby jekyll jsduck jsonnet keepassxc kramdown-asciidoc krane ledger-web libsForQt5.kde-gtk-config licensee linux-router linux-router-without-wifi lolc
at lvmsync mailcatcher maphosts mastodon matter-compiler mdcat mdl metasploit mikutter mkvtoolnix mkvtoolnix-cli mob mpvScripts.convert mruby neovim neovim-qt neovim-remote neuron-notes newsboat nix-prefetch-git nix-prefetch-scripts nix-update-sou
rce numix-gtk-theme nux nvfetcher nvimpager ocf-resource-agents ocserv one_gadget openvscode-server openwebrx orca ostinato overcommit oxidized pantheon.elementary-session-settings papertrail pgsync pistol plausible pleroma polar prefetch-yarn-dep
s procodile pry pt puppet-bolt puppet-lint pws python310Packages.gruut-ipa python310Packages.pyshark python39Packages.phonemizer python39Packages.pyshark r10k rake reckon redis-dump redmine reposurgeon riemann-dash riemann-tools ripgrep ripgrep-all rnp ronn roundup ruby-zo
om rubyPackages.atk rubyPackages.gdk_pixbuf2 rubyPackages.gtk2 rubyPackages.sassc rubyPackages_3_0.atk rubyPackages_3_0.gdk_pixbuf2 rubyPackages_3_0.gtk2 rubyPackages_3_0.sassc rubyPackages_3_1.atk rubyPackages_3_1.gdk_pixbuf2 rubyPackages_3_1.gtk
2 rubyPackages_3_1.sassc rufo sass scss-lint sensu spacevim sparkleshare speechd sqlint stellar-core styx sycl-info t tapview taskjuggler td teamocil termshark terraform-landscape terraforming timetrap timewarrior travis tree-from-tags tts twurl u
niscribe update-nix-fetchgit vagrant vgo2nix vimPlugins.command-t vpsfree-client vscode-extensions.asciidoctor.asciidoctor-vscode warzone2100 watson-ruby wayback_machine_downloader webcat weechat weechat-unwrapped wifite2 wireshark wireshark-cli w
pscan wsjtx xcode-install xcpretty yarn2nix yosys-bluespec zerotierone zsteg zyn-fusion
```

Build failures are unrelated to this update (= same on master).
