From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-igd: 0.2.5 -> 1.2.0
Date: Sat, 13 Mar 2021 00:47:27 +0000
Message-ID: <116118.c797834437@nixpkgs.nixlore.dev>
In-Reply-To: <116118@nixpkgs.nixlore.dev>
References: <116118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116118#issuecomment-797834437
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116118` at 86aee92e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt514.kdenlive
- openmodelica
- termplay
- xmonad_log_applet

  1 package failed to build (new failures):

- ib-controller <https://gist.github.com/66f21721881d778c31490f9db5972f8f>

  231 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- areca
- astroid
- aws-workspaces
- azureus
- balsa
- birdfont
- ...

  83 packages built successfully:

- audio-recorder <https://gist.github.com/64f1998fd2615e2a880d020a18228380>
- baresip <https://gist.github.com/05aa46f664546e994c67b4c21025fc0e>
- brasero
- brasero-original <https://gist.github.com/984044da112f3d3ac6c1246284b0ca01>
- byzanz <https://gist.github.com/cdd22936b4a9294860a8872653a57fdb>
- cawbird <https://gist.github.com/01f72b8118bc5f053ecfbcf1a34c360e>
- enlightenment.rage <https://gist.github.com/74aea64db8e324254fc9fbd6c333552f>
- evince <https://gist.github.com/f2fbcd109395293f98d695c50b4793e0> (gnome3.evince)
- farstream <https://gist.github.com/50517a09d095c06b70f4429927e70965>
- gajim <https://gist.github.com/8a9f9ebd2eb3a0056ee653e2bb07158c>
- gcompris <https://gist.github.com/5f91498eb55245fdae734f3d101c64dc>
- gmrender-resurrect <https://gist.github.com/19a2add91e86f6d40f9ec3f20767523d>
- gnome-network-displays <https://gist.github.com/20b78b1c3fdee6634d07a42332df4e34>
- gscrabble <https://gist.github.com/6d67383f4ef77673367d8f17ea2579c5>
- gst_all_1.gst-editing-services <https://gist.github.com/e776b5370f354b07a3b5c53bee9b5d8b>
- gst_all_1.gst-plugins-bad <https://gist.github.com/694e655244b9a588a8ce884164ca5b90>
- gst_all_1.gst-rtsp-server <https://gist.github.com/7ac2c9edac5ee1dcd71e09e4c484e74c>
- gst_all_1.gst-vaapi <https://gist.github.com/9dcd15bbbad552c76f04359af356b078>
- gupnp-igd <https://gist.github.com/2a413b62be0802dc05be60daa08c320e>
- libnice <https://gist.github.com/ae010a7dea69c9f9271394abe8ca4f03>
- libsForQt5.dragon <https://gist.github.com/247d5116f554bdffa824c1085a601ace> (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kamoso <https://gist.github.com/266bdb78c957dedfcdd0ff987cf988c8> (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer <https://gist.github.com/9b4f9f3aeae1f5dbf8765313851ef37c> (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer <https://gist.github.com/9879862e6bd08a4d859e2bdfbba8bf69>
- libsForQt514.dragon <https://gist.github.com/4a62d38ad7144d83fdb7ec4d851751a9>
- libsForQt514.kamoso <https://gist.github.com/ad7b9dde20e3437dc5475a9251a6f10e>
- libsForQt514.phonon-backend-gstreamer <https://gist.github.com/177ec7fdef4a06095a40a902e3782f6b>
- mailnag <https://gist.github.com/f1bbb4f1774141ac9649a09b4e2f9293>
- mopidy-iris <https://gist.github.com/b0ae53c639a5b491f6ee24c5382443b4>
- mopidy-local <https://gist.github.com/a469a6c6c30f3672c4b64d26cccc491a>
- mopidy-mopify <https://gist.github.com/9495a28ddeb02417fee011ae59327e72>
- mopidy-mpd <https://gist.github.com/fd45fa82f8539f2dae82b45fce39221f>
- mopidy-mpris <https://gist.github.com/29a432c5249e626fe4e3cfba7a7b89b2>
- mopidy-musicbox-webclient <https://gist.github.com/878474bf8b53a8770bfc89e87af92878>
- mopidy-scrobbler <https://gist.github.com/d9288472f31f5954072dd4b6577769a5>
- mopidy-somafm <https://gist.github.com/abbcbbd5948c211fd4a6d2d18bfe519b>
- mopidy-soundcloud <https://gist.github.com/7b05163072c4c79132307ab05ccfae93>
- mopidy-spotify-tunigo <https://gist.github.com/fc190bf06d2ffede33b57a1c3195ab1a>
- mopidy-subidy <https://gist.github.com/eb8ca96e34a4158ccfd254cf84abb52f>
- mopidy-tunein <https://gist.github.com/c4d7925638aca5a34d3636cf7399de45>
- mopidy-youtube <https://gist.github.com/e8548e6bfd68e7ef419cadf2718a811b>
- pantheon.elementary-camera <https://gist.github.com/6cdca703e3601095783f6a235ecc84b7>
- pantheon.elementary-music <https://gist.github.com/637a6ef27d871753dfe49f7c6cd0f972>
- pantheon.elementary-videos <https://gist.github.com/9342c9a83a6b43fe0e69f2589e4cf126>
- parlatype <https://gist.github.com/16d5e69a62aa86554b80ce5c505ac9fc>
- picard <https://gist.github.com/2f84749e837591a66951ba38d63a5b90>
- pidgin <https://gist.github.com/90fcd47acd57ec0138522485fa6f065c>
- pidgin-carbons <https://gist.github.com/ebd92b23dc036337904e737ddfa04161>
- pidgin-latex <https://gist.github.com/21f65e24440e6502ae425e65d0f04afd>
- pidgin-mra <https://gist.github.com/c56dfc23e05a457c16a2a2cabdda919a>
- pidgin-msn-pecan <https://gist.github.com/913e90a0d716f06553e3306f9ad980a7>
- pidgin-opensteamworks <https://gist.github.com/37ca8baf8a513278c75c39b53e55526d>
- pidgin-osd <https://gist.github.com/9f867589828231ffb26ecbc7880aceaa>
- pidgin-otr <https://gist.github.com/1caa5b6d490eb31ce0d644ad76cf6e73>
- pidgin-sipe <https://gist.github.com/05e724951c7d027b337381eac4b23c8a>
- pidgin-skypeweb <https://gist.github.com/b5cdec527dbf72ad1a1efc1ccc7ffa1b>
- pidgin-window-merge <https://gist.github.com/7b2acb1ea0b13c3e9dad37ff80d946f3>
- pidgin-xmpp-receipts <https://gist.github.com/3718946839763abafdf851672e9ee08d>
- pithos <https://gist.github.com/45457a8935a4459544942acade47e052>
- pitivi <https://gist.github.com/ff41246279ca7686e3af9a693e241692>
- purple-discord <https://gist.github.com/2447618480699c529a726b05782bb3b1>
- purple-facebook <https://gist.github.com/1b778b917fbf6a58d4338f4b30a128f7>
- purple-hangouts <https://gist.github.com/5a21e4716122eabe4629746791aac8b3>
- purple-lurch <https://gist.github.com/f706b66a368f02c1e966ff0b66f49adc>
- purple-matrix <https://gist.github.com/444234dfc4f4545c95494b30e3bab53d>
- purple-slack <https://gist.github.com/466719bc183f19a4b596da2b5ddd7e09>
- purple-vk-plugin <https://gist.github.com/b381d86fc7854f3d21f97db8c63f3cf3>
- purple-xmpp-http-upload <https://gist.github.com/244f736b90d9466f0b23e6fad38432f5>
- python38Packages.kivy <https://gist.github.com/3013287a783165a832d36b60043329db>
- qt-video-wlr <https://gist.github.com/96544264358021b653b4d0c16de720db>
- qutebrowser <https://gist.github.com/adabeb27b66442c666a64c0b80b5b960>
- run-scaled <https://gist.github.com/d0626ae17b052084ac773338756c4757>
- skype4pidgin <https://gist.github.com/7ea5ad70b65c89ce006357aaf56a75e4>
- sound-juicer <https://gist.github.com/8ffa7e93901cac18b8f014a4f46c9e94>
- telegram-purple <https://gist.github.com/6bd9f2ff19f6fae5f1121ce216f0ab51>
- telepathy-farstream <https://gist.github.com/8b692d496851692918464e1a976da68c>
- telepathy-gabble <https://gist.github.com/6dad9b8ef3670e172f230da433be525a>
- telepathy-haze <https://gist.github.com/0c293e38a3b8d278d8ea9437255a9d6e>
- toxprpl <https://gist.github.com/ae8c9335fbdab40eaaba00479f1e5f55>
- vokoscreen-ng <https://gist.github.com/3680c9ee7c387559ad7ad2ea2b5d3c0d>
- xfce.parole <https://gist.github.com/6d1cae9bab05b19a9c160f72116aef9b>
- xpra <https://gist.github.com/7a1c9ee6c51d7805bebd0fec25f911b4>
- yaxg <https://gist.github.com/5575fb9c6e5e41175f482f3a768979f3>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gupnp-igd/default.nix:55:3:
```
   |
55 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gupnp-igd/default.nix:58:5:
```
   |
58 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 116118` at 86aee92e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gtkd
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt514.kdenlive
- openmodelica
- pulseeffects-legacy
- pulseeffects-pw
- ...

  1 package failed to build (new failures):

- ib-controller <https://gist.github.com/ec6a9faece48e7e590bec01699a9fb7f>

  185 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- astroid
- balsa
- bookworm
- bubblemail
- caerbannog
- calls
- ...

  82 packages built successfully:

- audio-recorder <https://gist.github.com/06f43843df1af1486df0daa410e80503>
- baresip <https://gist.github.com/7a3d303cab2851bbc5f2258a27d7e88d>
- brasero
- brasero-original <https://gist.github.com/34cfcdef3d225bb3ca8015e8b42fbefd>
- byzanz <https://gist.github.com/d98e98de9ec8bfed8def7a7dae2d5b2c>
- cawbird <https://gist.github.com/fe6233fc1c0120eae280cd5fb85d4260>
- denemo <https://gist.github.com/c6fa88c99d8ee0afb2476b4cd9ab69a8>
- enlightenment.rage <https://gist.github.com/9b96992f0a269ad4ebb7dcad85f01b14>
- evince <https://gist.github.com/afbff17300302127ba2b82c4db011317> (gnome3.evince)
- farstream <https://gist.github.com/b3d8ba9886d76fd15bb6c3a738dc2051>
- gajim <https://gist.github.com/3ad601e2e51a5d5dbf278991b900e5bc>
- gcompris <https://gist.github.com/7462da7b3c0f5912ae47cac5b0116f66>
- gmrender-resurrect <https://gist.github.com/e1ab17bcc64564a114a7ec99c43e8493>
- gnome-network-displays <https://gist.github.com/c68210a24f16f78bfecacaec3443418e>
- gscrabble <https://gist.github.com/c968981ca1e004c9c68265eca1587726>
- gst_all_1.gst-editing-services <https://gist.github.com/6622e5e17ffca86087735093c9d4d356>
- gst_all_1.gst-plugins-bad <https://gist.github.com/a5b0c2e786c0fdfb18167e503d3e5d58>
- gst_all_1.gst-rtsp-server <https://gist.github.com/a6d1a9200b492bf6d57a18828332257d>
- gst_all_1.gst-vaapi <https://gist.github.com/009f5030eeb8016732628764b5883b2c>
- gupnp-igd <https://gist.github.com/b5743163d9a95d743898ee1d1970e371>
- libnice <https://gist.github.com/ed72df53648e1c2771c1b96efceb45d5>
- libsForQt5.dragon <https://gist.github.com/9fde528ad2ab1e25dbf139cb97f16b54> (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kamoso <https://gist.github.com/546da63ea935090782606adc600a9c6e> (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer <https://gist.github.com/1afeac3123ab03558b8ff0e5407da5e9> (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer <https://gist.github.com/97eb7f98724e87d352ac1d18e23c14a5>
- libsForQt514.dragon <https://gist.github.com/bf3e35eda0f71378490e473253b42385>
- libsForQt514.kamoso <https://gist.github.com/6ca75da5b759b7f6ae94ea8831916b15>
- libsForQt514.phonon-backend-gstreamer <https://gist.github.com/4c64d92dfaa33f03657ff3f169f87623>
- mailnag <https://gist.github.com/affa9508b62d7dd2c1a41bb3cef8a6e7>
- mopidy-iris <https://gist.github.com/67f45c6edcfaa991b880a20dad09c61e>
- mopidy-local <https://gist.github.com/d191771af38c36a64ce9f51601240dc5>
- mopidy-mopify <https://gist.github.com/e6cdb014cac4973d6975a34cb4c49f08>
- mopidy-mpd <https://gist.github.com/a66c879216a255bf1f1cef27501a903b>
- mopidy-mpris <https://gist.github.com/c4cf955ceabe39167139620d064b7c15>
- mopidy-musicbox-webclient <https://gist.github.com/23cc434979ef57d7cd3242d837fab487>
- mopidy-scrobbler <https://gist.github.com/fbf58eb311b2e37dc7336f7e504c7e8e>
- mopidy-somafm <https://gist.github.com/d6169ed44c3f4bcd4240dff1fc143f0e>
- mopidy-soundcloud <https://gist.github.com/cd8efbcf0ea3a2f77be9c12daceea8fa>
- mopidy-subidy <https://gist.github.com/e22f42f505d0978a7007586242a5a87b>
- mopidy-tunein <https://gist.github.com/679bb8bcd894a5eff934aaf8609971dc>
- mopidy-youtube <https://gist.github.com/9a63f809346dbe79c084c0ebff48c0b4>
- pantheon.elementary-camera <https://gist.github.com/14b267afe586291e18fa8ad3dc0a53b5>
- pantheon.elementary-music <https://gist.github.com/bf08d0848d0890e436757d9043df957b>
- pantheon.elementary-videos <https://gist.github.com/7596ab49267b8aa6a3a2d23ce7c5d627>
- parlatype <https://gist.github.com/f78b8bfa43c717b6a707c20a0fadf9a2>
- picard <https://gist.github.com/b2f04ecfccd282108858a7248e3c72ac>
- pidgin <https://gist.github.com/f29d52cebb7152f20b65aa448dc0207f>
- pidgin-carbons <https://gist.github.com/ac1124d17b0eb988d99f999986f146f7>
- pidgin-latex <https://gist.github.com/5ebf7568a4ff0818b25c2228f6262254>
- pidgin-mra <https://gist.github.com/82845db6403b16866dc674c2c26399b3>
- pidgin-msn-pecan <https://gist.github.com/b30fd2cac2b84ec31ade029ad52de1c7>
- pidgin-opensteamworks <https://gist.github.com/c8881ad13a0e6f4441f6334fb14c5205>
- pidgin-osd <https://gist.github.com/463eabe62cf825a6ce2fc1c1d95a2a67>
- pidgin-otr <https://gist.github.com/047b9fd8ed79dae8df74436a2715dd6a>
- pidgin-sipe <https://gist.github.com/ff87d52dc060a26f4ad9beff7e3ab741>
- pidgin-skypeweb <https://gist.github.com/47d77ae79ff67aee6dc37b6b589dd855>
- pidgin-window-merge <https://gist.github.com/e94f5d692d3410c297781a90f72773c0>
- pidgin-xmpp-receipts <https://gist.github.com/80ca60efcf61212f8cc7ea04aa8b76d5>
- pithos <https://gist.github.com/3858a89b7cb65240794602321e011b92>
- pitivi <https://gist.github.com/792584a3125eabe91134c04913a1c102>
- purple-discord <https://gist.github.com/6dc5d5ec8ce0d0d5e2f0d552cda6def1>
- purple-facebook <https://gist.github.com/476b22929cb9e0c81b366d52f8c30179>
- purple-hangouts <https://gist.github.com/9d8baedfb093fbd6905be40e466efae9>
- purple-lurch <https://gist.github.com/b84d33f2e468cafeb2edaac345252dfe>
- purple-matrix <https://gist.github.com/e300a1df343a4f05a5e7de64c0a4747d>
- purple-slack <https://gist.github.com/e0fc29ce212372effc7f8b11a4a14b4b>
- purple-vk-plugin <https://gist.github.com/558d38c67623a931d89a7db312d1de5d>
- purple-xmpp-http-upload <https://gist.github.com/c93fa8513c2ca17dd0f5794e2506ed40>
- python39Packages.kivy <https://gist.github.com/1e61893832a489a5c8f30a38920bfdfe>
- qt-video-wlr <https://gist.github.com/ee19e7ef3cf6386722385b5ad063c35f>
- qutebrowser <https://gist.github.com/02b7e5bb900c119a8cb8d89381a9f8d3>
- run-scaled <https://gist.github.com/f12c0eaf6ee0562ed98d9f8bc6d3e54e>
- skype4pidgin <https://gist.github.com/1c98a2a732623f71607591e99c1306b2>
- sound-juicer <https://gist.github.com/ae76e24690393008089007ac944c85b5>
- telegram-purple <https://gist.github.com/3c0a8d09a076d16e25293cd14fa0c27b>
- telepathy-farstream <https://gist.github.com/54b5aef0f346bd5597369aafabb75e22>
- telepathy-gabble <https://gist.github.com/20699354796fbe5889a8262d008c00f9>
- telepathy-haze <https://gist.github.com/863a86a4f2857518b33fd66ccbd2baab>
- toxprpl <https://gist.github.com/b2b0779ca65b7fc66c55786085b74601>
- xfce.parole <https://gist.github.com/d367c0755186c740db1a7064f3ec6071>
- xpra <https://gist.github.com/bbcc4b7c8cbf450b54af394b4a082d1b>
- yaxg <https://gist.github.com/48050fa2574026e27bfa5394945369b1>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gupnp-igd/default.nix:55:3:
```
   |
55 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gupnp-igd/default.nix:58:5:
```
   |
58 |     license = licenses.lgpl21;
   |     ^
```
