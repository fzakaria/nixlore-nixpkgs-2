From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.inflect: 6.0.2 -> 6.0.4
Date: Sat, 08 Apr 2023 16:43:15 +0000
Message-ID: <225243.c1500929848@nixpkgs.nixlore.dev>
In-Reply-To: <225243@nixpkgs.nixlore.dev>
References: <225243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225243#issuecomment-1500929848
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 225243` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- hackneyed
- tts
- tts.dist

  36 packages failed to build:

- cwltool
- cwltool.dist
- pip-audit
- pip-audit.dist
- python310Packages.cwl-upgrader
- python310Packages.cwl-upgrader.dist
- python310Packages.cwl-utils
- python310Packages.cwl-utils.dist
- python310Packages.mapbox
- python310Packages.mapbox.dist
- python311Packages.cachecontrol
- python311Packages.cachecontrol.dist
- python311Packages.cherrypy
- python311Packages.cherrypy.dist
- python311Packages.cwl-upgrader
- python311Packages.cwl-upgrader.dist
- python311Packages.cwl-utils
- python311Packages.cwl-utils.dist
- python311Packages.jaraco-abode
- python311Packages.jaraco-abode.dist
- python311Packages.jaraco-net
- python311Packages.jaraco-net.dist
- python311Packages.mapbox
- python311Packages.mapbox.dist
- python311Packages.pyalgotrade
- python311Packages.pyalgotrade.dist
- python311Packages.pylxd
- python311Packages.pylxd.dist
- python311Packages.schema-salad
- python311Packages.schema-salad.dist
- python311Packages.scikit-bio
- python311Packages.scikit-bio.dist
- python311Packages.ws4py
- python311Packages.ws4py.dist
- spring
- springLobby

  175 packages built:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- ayu-theme-gtk
- capitaine-cursors
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- cinnamon.cinnamon-screensaver
- cinnamon.iso-flags-png-320x420
- cinnamon.iso-flags-svg
- clevis
- clevis.man
- coreboot-configurator
- dblatexFull
- disorderfs
- emojione
- errbot
- errbot.dist
- fava
- fava.dist
- fim
- flexget
- flexget.dist
- gnomecast
- gnomecast.dist
- heisenbridge
- heisenbridge.dist
- hikounomizu
- home-assistant-component-tests.abode
- inkscape
- inkscape-with-extensions
- iso-flags
- k40-whisperer
- kabeljau
- rep (kakounePlugins.rep)
- luksmeta
- mate.mate-utils
- mnemosyne
- mnemosyne.dist
- mojave-gtk-theme
- numix-cursor-theme
- numix-solarized-gtk-theme
- pdm
- pdm.dist
- plata-theme
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- pop-gtk-theme
- python310Packages.cachecontrol
- python310Packages.cachecontrol.dist
- python310Packages.cairo-lang
- python310Packages.cairo-lang.dist
- python310Packages.cheroot
- python310Packages.cheroot.dist
- python310Packages.cherrypy
- python310Packages.cherrypy.dist
- python310Packages.cssutils
- python310Packages.cssutils.dist
- python310Packages.diagrams
- python310Packages.diagrams.dist
- python310Packages.diff-cover
- python310Packages.diff-cover.dist
- python310Packages.inflect
- python310Packages.inflect.dist
- python310Packages.irc
- python310Packages.irc.dist
- python310Packages.jaraco-abode
- python310Packages.jaraco-abode.dist
- python310Packages.jaraco-email
- python310Packages.jaraco-email.dist
- python310Packages.jaraco-net
- python310Packages.jaraco-net.dist
- python310Packages.jaraco-test
- python310Packages.jaraco-test.dist
- python310Packages.jaraco_collections
- python310Packages.jaraco_collections.dist
- python310Packages.jaraco_itertools
- python310Packages.jaraco_itertools.dist
- python310Packages.jaraco_text
- python310Packages.jaraco_text.dist
- python310Packages.jinja2_pluralize
- python310Packages.jinja2_pluralize.dist
- python310Packages.pipdeptree
- python310Packages.pipdeptree.dist
- python310Packages.premailer
- python310Packages.premailer.dist
- python310Packages.pyalgotrade
- python310Packages.pyalgotrade.dist
- python310Packages.pycaption
- python310Packages.pycaption.dist
- python310Packages.pylxd
- python310Packages.pylxd.dist
- python310Packages.schema-salad
- python310Packages.schema-salad.dist
- python310Packages.scikit-bio
- python310Packages.scikit-bio.dist
- python310Packages.tinycss
- python310Packages.tinycss.dist
- python310Packages.web
- python310Packages.web.dist
- python310Packages.webdav4
- python310Packages.webdav4.dist
- python310Packages.ws4py
- python310Packages.ws4py.dist
- python310Packages.wsgidav
- python310Packages.wsgidav.dist
- python311Packages.cairo-lang
- python311Packages.cairo-lang.dist
- python311Packages.cheroot
- python311Packages.cheroot.dist
- python311Packages.cssutils
- python311Packages.cssutils.dist
- python311Packages.diagrams
- python311Packages.diagrams.dist
- python311Packages.diff-cover
- python311Packages.diff-cover.dist
- python311Packages.inflect
- python311Packages.inflect.dist
- python311Packages.irc
- python311Packages.irc.dist
- python311Packages.jaraco-email
- python311Packages.jaraco-email.dist
- python311Packages.jaraco-test
- python311Packages.jaraco-test.dist
- python311Packages.jaraco_collections
- python311Packages.jaraco_collections.dist
- python311Packages.jaraco_itertools
- python311Packages.jaraco_itertools.dist
- python311Packages.jaraco_text
- python311Packages.jaraco_text.dist
- python311Packages.jinja2_pluralize
- python311Packages.jinja2_pluralize.dist
- python311Packages.pipdeptree
- python311Packages.pipdeptree.dist
- python311Packages.premailer
- python311Packages.premailer.dist
- python311Packages.pycaption
- python311Packages.pycaption.dist
- python311Packages.tinycss
- python311Packages.tinycss.dist
- python311Packages.web
- python311Packages.web.dist
- python311Packages.webdav4
- python311Packages.webdav4.dist
- python311Packages.wsgidav
- python311Packages.wsgidav.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- sabnzbd
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sqlfluff
- sqlfluff.dist
- tang
- tang.man
- tebreak
- tebreak.dist
- tribler
- volantes-cursors
- wpa_supplicant_gui
