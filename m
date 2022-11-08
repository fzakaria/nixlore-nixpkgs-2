From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: improve cross-compilation support
Date: Tue, 08 Nov 2022 19:58:39 +0000
Message-ID: <200248.c1307757515@nixpkgs.nixlore.dev>
In-Reply-To: <200248@nixpkgs.nixlore.dev>
References: <200248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200248#issuecomment-1307757515
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review result on x86_64-linux:

13 packages marked as broken and skipped:
chrome-gnome-shell elementary-planner elisa gnome2.gvfs libsForQt512.elisa libsForQt512.kio-extras libsForQt512.phonon-backend-vlc libsForQt514.elisa libsForQt514.kio-extras libsForQt514.phonon-backend-vlc mailnagWithPlugins pantheon.elementary-tasks xmonad_log_applet

1 package failed to build:
obs-studio-plugins.obs-ndi

108 packages built:
adapta-gtk-theme almanah amarok arcanPackages.all-wrapped arcanPackages.arcan arcanPackages.arcan-wrapped arcanPackages.cat9-wrapped arcanPackages.durden-wrapped arcanPackages.pipeworld-wrapped arcanPackages.prio-wrapped arcanPackages.xarcan bubblemail calibre calls cantata chatty cinnamon.cinnamon-common cinnamon.cinnamon-control-center cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver cinnamon.nemo clementine empathy endeavour evolution evolution-data-server evolution-data-server-gtk4 evolution-ews evolutionWithPlugins folks gfbgraph gmtp gnome-browser-connector gnome-online-accounts gnome-photos gnome-recipes gnome.cheese gnome.geary gnome.gnome-applets gnome.gnome-calendar gnome.gnome-contacts gnome.gnome-control-center gnome.gnome-flashback gnome.gnome-initial-setup gnome.gnome-music gnome.gnome-notes gnome.gnome-online-miners gnome.gnome-panel gnome.gnome-session gnome.gnome-shell gnome.gnome-terminal gnome.gnome-tweaks gnome.gvfs gnome.nixos-gsettings-overrides gnome.totem gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.system-monitor grilo-plugins jmtpfs kaffeine kphotoalbum libgdata libmtp libsForQt5.elisa libsForQt5.kio-extras libsForQt5.phonon-backend-vlc libvlc libzapojit megaglest minitube mojave-gtk-theme mtpfs obs-studio obs-studio-plugins.looking-glass-obs obs-studio-plugins.obs-backgroundremoval obs-studio-plugins.obs-gstreamer obs-studio-plugins.obs-hyperion obs-studio-plugins.obs-move-transition obs-studio-plugins.obs-multi-rtmp obs-studio-plugins.obs-nvfbc obs-studio-plugins.obs-pipewire-audio-capture obs-studio-plugins.obs-vkcapture obs-studio-plugins.obs-websocket obs-studio-plugins.wlrobs openlpFull pantheon.elementary-calendar pantheon.elementary-greeter pantheon.elementary-mail pantheon.elementary-session-settings pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-with-plugs pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-datetime pantheon.wingpanel-with-indicators phosh pympress python310Packages.python-vlc python39Packages.python-vlc qtscrobbler rabbitvcs reaper rhythmbox spaceFM strawberry vimix-gtk-themes vlc whitesur-gtk-theme
