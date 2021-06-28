From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp: 1.2.4 -> 1.2.7
Date: Mon, 28 Jun 2021 05:13:23 +0000
Message-ID: <128448.c869361897@nixpkgs.nixlore.dev>
In-Reply-To: <128448@nixpkgs.nixlore.dev>
References: <128448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128448#issuecomment-869361897
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128448` at 9216c9f1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- gtkd
- odpdown
- pulseeffects-legacy
- pulseeffects-pw
- termplay
- tilix
- yaxg

  97 packages failed to build:

- audio-recorder <https://gist.github.com/e347993e249c1c65ae1b18744354aeb7>
- baresip <https://gist.github.com/5e11fa542399d35800e2b3165b319d82>
- brasero <https://gist.github.com/ffa2eab48c97822ce7488095999fa7a6>
- brasero-original <https://gist.github.com/696779dd3759240d4ca94138653db678>
- byzanz <https://gist.github.com/1bcaf5ebf6990e6d96400f6f03fd67eb>
- dleyna-connector-dbus <https://gist.github.com/d1401b0901c0e6cdbcf1a4386ad6b755>
- dleyna-core <https://gist.github.com/6504d878a05710f623e039793ac84792>
- dleyna-renderer <https://gist.github.com/222dbc374333799429cddf57535a65a8>
- dleyna-server <https://gist.github.com/4935e23a555e220404f66537e3511ced>
- enlightenment.rage <https://gist.github.com/0e34d496bdca1e4fdc37fc19380558d9>
- evince <https://gist.github.com/a0b2c6b5b0ced7818807e0b9cd125de1> (gnome.evince)
- farstream <https://gist.github.com/ec0231f767f59d8232fd8c9bfe74d71f>
- fcitx5-gtk <https://gist.github.com/c77f5efca5ebd41ee3391390b994bae8>
- fcitx5-with-addons <https://gist.github.com/24dbebb6740a91d29d9072f5fd919394>
- gajim <https://gist.github.com/0657e08a3b8492295b3576c4ffe637dc>
- gcompris <https://gist.github.com/ff65b4271db09ecc4e2c62e3b6012e17>
- gmrender-resurrect <https://gist.github.com/463dfe97910d28a7d15f3b8a8b40c7f1>
- gnome-network-displays <https://gist.github.com/67caa2a74eb245888378b43fa121b20a>
- gnome.gnome-chess <https://gist.github.com/2455a8b490466bfe3854304076844687>
- gnome.gnome-sound-recorder <https://gist.github.com/184c9cad91850c72e3a5b6eaca12fdb2>
- gscrabble <https://gist.github.com/171c42002f9610aac05d845aff8fe0ac>
- gst_all_1.gst-editing-services <https://gist.github.com/0d5a38e218405fba2e08c94e6ea0107c>
- gst_all_1.gst-plugins-bad <https://gist.github.com/5ddb41f7f4a10ee0a6c73f46f55e249d>
- gst_all_1.gst-rtsp-server <https://gist.github.com/5d70f7deeea519e8129ec48242af8d1f>
- gst_all_1.gst-vaapi <https://gist.github.com/5f6c8daf5c473fec83a9a10eb501a7bc>
- gtk4 <https://gist.github.com/18b73a0f19e0fda1c0d37076c4b12180>
- gupnp-igd <https://gist.github.com/d0fe050e1557ff1738f625bf5aec67f5>
- gupnp-tools <https://gist.github.com/c8b2f7a95398d31ac762d916abeb74aa>
- helvum <https://gist.github.com/910c013f938ccd64fd6b67c582d6ba6f>
- ib-controller <https://gist.github.com/b7f5beac7674b8ce0281d369dddae92b>
- kaidan <https://gist.github.com/56d06772ff1a58c7859c96aee1593e05>
- kooha <https://gist.github.com/7478c3cd924859b569d2406c1f292ef4>
- libadwaita <https://gist.github.com/0127f663e0a0d2cacabdfc555a71b33a>
- libnice <https://gist.github.com/58c061beafdd351a5b96478c33cc3381>
- libsForQt5.dragon <https://gist.github.com/59fd85c47a6ee3a07e924796dfad376b> (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kamoso <https://gist.github.com/7c2d5bccbfa9a6864f7fa63d10e53f14> (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer <https://gist.github.com/cf701705ca755c63920f0a449aa2918a> (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer <https://gist.github.com/ac9d69693f1cc7662b041df410811164>
- libsForQt514.phonon-backend-gstreamer <https://gist.github.com/5c1b0fbcdc177985ca1fb9c015062553>
- lollypop <https://gist.github.com/d50bb56e516657be8120c4ffdf85f906>
- mailnag <https://gist.github.com/fc7ac53f61d11fd3ed316eddc129fcbc>
- mate.caja-extensions <https://gist.github.com/3ecfa0bbfcdbabbbd6de928fdd0fef35>
- megapixels <https://gist.github.com/705339662ffc8e8f0a9d285c6f734b2c>
- mopidy-iris <https://gist.github.com/dfdd804816c42c77b5e9f73bdd42ede9>
- mopidy-local <https://gist.github.com/3e1713a3936af1a64d4ffc4e98690ab3>
- mopidy-mopify <https://gist.github.com/ef5b5261233ecf10cc287b7915bdeced>
- mopidy-mpd <https://gist.github.com/0988f37de1804766df65bc34483b0223>
- mopidy-mpris <https://gist.github.com/5157f9c0a3c2602387162df65e7caf42>
- mopidy-musicbox-webclient <https://gist.github.com/b660dd6521bcc6757d3ecf1a96b1fda4>
- mopidy-podcast <https://gist.github.com/f7b40829b7ce029d48f4172c9dbe1a6a>
- mopidy-scrobbler <https://gist.github.com/9106957dd29998f5e08d8e8931f8263e>
- mopidy-somafm <https://gist.github.com/94fb5ddfac842a8f630140ee02f45f2d>
- mopidy-soundcloud <https://gist.github.com/1371078606be70db32a290749dfff634>
- mopidy-subidy <https://gist.github.com/3f8053de1c32d68412adc2e53db2186e>
- mopidy-tunein <https://gist.github.com/131b18e603a32e14d385920ed4b455e3>
- mopidy-youtube <https://gist.github.com/943a5125f73e78e654fb007d65c77eb4>
- mousai <https://gist.github.com/fe0133c850d32d7ac51bb37e2543cc0b>
- notejot <https://gist.github.com/53cfe275dc7ce7cd2a92d01b11d0df5b>
- pantheon.elementary-camera <https://gist.github.com/4e9f37745c3439fe0ddd17c80e22a385>
- pantheon.elementary-videos <https://gist.github.com/63ddf6b5115f01de470d09a90aa990e4>
- parlatype <https://gist.github.com/881a9d684ac3e80da8970cc999541be7>
- picard <https://gist.github.com/f29be63d211045e6e068e084e6c15556>
- pidgin <https://gist.github.com/3c8dd2d30d37bffb0935ef0123731f4b>
- pidgin-carbons <https://gist.github.com/8e454df07ca75e918ead426608a05df8>
- pidgin-latex <https://gist.github.com/445689833e59503a7126969fdc35c749>
- pidgin-mra <https://gist.github.com/7d3accd0ee568f49ee9a76d01e8d599d>
- pidgin-msn-pecan <https://gist.github.com/fcd0109cb23af60083d20254974521ae>
- pidgin-opensteamworks <https://gist.github.com/09f6aa80c090abbaa3c41e8a76ce7276>
- pidgin-osd <https://gist.github.com/b4099c6d3af381665d116265155e70e4>
- pidgin-otr <https://gist.github.com/150851c90efab84014b1498a30fd3027>
- pidgin-sipe <https://gist.github.com/b886deee9e66ae043ceb54272c909a15>
- pidgin-skypeweb <https://gist.github.com/59991e3593ed69f4bd90ac418f3afde3>
- pidgin-window-merge <https://gist.github.com/6b62831cbf3c9920739c409cd08c127c>
- pidgin-xmpp-receipts <https://gist.github.com/95db45a745dc05d9f708bc16ec55d8a7>
- pithos <https://gist.github.com/a6e55f0a96348e852f8e8d8d9a53b7bf>
- pitivi <https://gist.github.com/e5794463f71382e8e53e298383904fd7>
- purple-discord <https://gist.github.com/4d7880d6ad9bdad7c00cf679d0367f9e>
- purple-facebook <https://gist.github.com/cdce7c7bd843b398f653bc3aaf6be7f0>
- purple-hangouts <https://gist.github.com/2cc495a70a91c374a902985b3a803ec6>
- purple-lurch <https://gist.github.com/f61d86636bcf4a8d551b39673ea129a8>
- purple-matrix <https://gist.github.com/fdb81a0ed6dd8cfbc24b930af60bf40b>
- purple-plugin-pack <https://gist.github.com/2639934bc7c3246e55a78235b9d0121e>
- purple-slack <https://gist.github.com/d7294818cabc27e4a88a9bbee75faa31>
- purple-vk-plugin <https://gist.github.com/e658b539c1e5e85c855d495d1a7dd841>
- purple-xmpp-http-upload <https://gist.github.com/85a607294990f981bacd4460aad8fb30>
- qt-video-wlr <https://gist.github.com/6b4d6aebb25af2b895152737bba2c859>
- qutebrowser <https://gist.github.com/fbe58d805a5a4ff8eeab0e40303e8d40>
- qxmpp <https://gist.github.com/c021e5bf14b49c05f6d2016c0b98b177>
- recapp <https://gist.github.com/0fdffd14ed6fcfd6467e45a306e4f0b0>
- run-scaled <https://gist.github.com/bbe35ad86020541f0d4852db00ef6fa6>
- skype4pidgin <https://gist.github.com/be905ba8533e646cfacbdbec8b37c713>
- sound-juicer <https://gist.github.com/6ee301aeb6e805280303f48d2241c375>
- telepathy-farstream <https://gist.github.com/6df34d115505cd449eb0d9508d7bba3c>
- telepathy-haze <https://gist.github.com/c2a5190e38c4f8603392002d1661b34e>
- toxprpl <https://gist.github.com/b04612288f05fa274d0bfe674beb70f6>
- xfce.parole <https://gist.github.com/4d0a3da51e9eeaba5824bb481c010974>
- xpra <https://gist.github.com/1ebd9cad7287415db8f0b8d1ce30af12>

  205 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- astroid
- balsa
- bookworm
- bubblemail
- calls
- cawbird
- ...

  1 package built successfully:

- gupnp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128448` at 9216c9f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- odpdown
- termplay
- yaxg

  15 packages failed to build:

- dleyna-connector-dbus <https://gist.github.com/c8d1cce942d899480c29d09fbe5b5a3f>
- dleyna-core <https://gist.github.com/391bf1850e8cb542584ab9e51b93754e>
- dleyna-renderer <https://gist.github.com/aed0bdae7921e8e235afa18534d0d760>
- dleyna-server <https://gist.github.com/5714506da534a1e110a575ad14720ff1>
- farstream <https://gist.github.com/4cce1ca926f1c99d481ab3611108915e>
- gajim <https://gist.github.com/f2e501c3cee2786a91143355a53a4610>
- gnome.rygel <https://gist.github.com/20a31db59e9d0b7685ef07ae2a25d1f2>
- gst_all_1.gst-editing-services <https://gist.github.com/67358e1dd8ca75f9b394ee83f991a736>
- gst_all_1.gst-plugins-bad <https://gist.github.com/2f073136daa299ec086d7075baeb4f07>
- gupnp-igd <https://gist.github.com/4b484bb9a9f0d658303e7ea566e6a14e>
- gupnp-tools <https://gist.github.com/aeb9de13370c725146d53111054848d9>
- hqplayerd <https://gist.github.com/b15472999b65acc0a77062bd74a0b608>
- libnice <https://gist.github.com/9b11258fd59dd87ba71b48d927ae16d2>
- mate.caja-extensions <https://gist.github.com/1d7f240b9eb9c99355e448c8d87d846a>
- mate.caja-with-extensions <https://gist.github.com/08e08d88f449f73f946d35b624d28667>

  345 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- areca
- astroid
- audio-recorder
- authenticator
- aws-workspaces
- azureus
- ...

  1 package built successfully:

- gupnp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
