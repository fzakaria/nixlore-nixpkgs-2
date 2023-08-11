From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.autocommand: 2.2.1 -> 2.2.2
Date: Fri, 11 Aug 2023 07:43:38 +0000
Message-ID: <247674.c1674335246@nixpkgs.nixlore.dev>
In-Reply-To: <247674@nixpkgs.nixlore.dev>
References: <247674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247674#issuecomment-1674335246
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 247674` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- hackneyed
- python310Packages.mapbox
- python310Packages.mapbox.dist
- spring
- springLobby

  21 packages failed to build:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- cwltool
- cwltool.dist
- python310Packages.cwl-upgrader
- python310Packages.cwl-upgrader.dist
- python310Packages.cwl-utils
- python310Packages.cwl-utils.dist
- python310Packages.schema-salad
- python310Packages.schema-salad.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  155 packages built:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- ayu-theme-gtk
- capitaine-cursors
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
- frigate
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
- pip-audit
- pip-audit.dist
- plata-theme
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- pop-gtk-theme
- pyload-ng
- pyload-ng.dist
- python310Packages.autocommand
- python310Packages.autocommand.dist
- python310Packages.cachecontrol
- python310Packages.cachecontrol.dist
- python310Packages.cacheyou
- python310Packages.cacheyou.dist
- python310Packages.cheroot
- python310Packages.cheroot.dist
- python310Packages.cherrypy
- python310Packages.cherrypy.dist
- python310Packages.cssutils
- python310Packages.cssutils.dist
- python310Packages.diagrams
- python310Packages.diagrams.dist
- python310Packages.inlinestyler
- python310Packages.inlinestyler.dist
- python310Packages.irc
- python310Packages.irc.dist
- python310Packages.jaraco-abode
- python310Packages.jaraco-abode.dist
- python310Packages.jaraco-collections
- python310Packages.jaraco-collections.dist
- python310Packages.jaraco-email
- python310Packages.jaraco-email.dist
- python310Packages.jaraco-net
- python310Packages.jaraco-net.dist
- python310Packages.jaraco-test
- python310Packages.jaraco-test.dist
- python310Packages.jaraco-text
- python310Packages.jaraco-text.dist
- python310Packages.premailer
- python310Packages.premailer.dist
- python310Packages.pyalgotrade
- python310Packages.pyalgotrade.dist
- python310Packages.pycaption
- python310Packages.pycaption.dist
- python310Packages.pylxd
- python310Packages.pylxd.dist
- python310Packages.scikit-bio
- python310Packages.scikit-bio.dist
- python310Packages.slack-bolt
- python310Packages.slack-bolt.dist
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
- python311Packages.autocommand
- python311Packages.autocommand.dist
- python311Packages.cheroot
- python311Packages.cheroot.dist
- python311Packages.cssutils
- python311Packages.cssutils.dist
- python311Packages.diagrams
- python311Packages.diagrams.dist
- python311Packages.inlinestyler
- python311Packages.inlinestyler.dist
- python311Packages.irc
- python311Packages.irc.dist
- python311Packages.jaraco-abode
- python311Packages.jaraco-abode.dist
- python311Packages.jaraco-collections
- python311Packages.jaraco-collections.dist
- python311Packages.jaraco-email
- python311Packages.jaraco-email.dist
- python311Packages.jaraco-net
- python311Packages.jaraco-net.dist
- python311Packages.jaraco-test
- python311Packages.jaraco-test.dist
- python311Packages.jaraco-text
- python311Packages.jaraco-text.dist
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
- sabnzbd
- tang
- tang.man
- tebreak
- tebreak.dist
- tribler
- volantes-cursors
- wpa_supplicant_gui
