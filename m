From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee: 0.20.4 -> 0.20.5
Date: Thu, 10 Feb 2022 22:58:23 +0000
Message-ID: <158921.r879622960@nixpkgs.nixlore.dev>
In-Reply-To: <158921@nixpkgs.nixlore.dev>
References: <158921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158921#pullrequestreview-879622960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/158921

3 packages marked as broken and skipped:
empathy gnome.empathy ping

2 packages failed to build:
libgda6 thiefmd

152 packages built:
agenda akira-unstable appeditor birdfont bookworm bubblemail calls ciano cinnamon.cinnamon-common cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver cinnamon.cjs cipher cozy dino elementary-planner ephemeral fcitx-engines.skk feedreader folks fondo formatter gencfsm gitg glom gnome-2048 gnome-latex gnome.anjuta gnome.atomix gnome.caribou gnome.five-or-more gnome.geary gnome.gnome-calculator gnome.gnome-contacts gnome.gnome-klotski gnome.gnome-maps gnome.gnome-mines gnome.gnome-nibbles gnome.gnome-robots gnome.gnome-sudoku gnome.libgnome-games-support gnome.rygel gnome.swell-foop gnome.tali gnonograms gtkd gtkpod gtranslator hashit hqplayerd ibus-engines.kkc ideogram khronos libdmapsharing libgda libgdamm libgee libhttpseverywhere libkkc libskk lightdm-enso-os-greeter markets minder monitor nasc notejot notes-up pantheon-tweaks pantheon.appcenter pantheon.contractor pantheon.elementary-calculator pantheon.elementary-calendar pantheon.elementary-camera pantheon.elementary-capnet-assist pantheon.elementary-code pantheon.elementary-dock pantheon.elementary-feedback pantheon.elementary-files pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-mail pantheon.elementary-music pantheon.elementary-notifications pantheon.elementary-onboarding pantheon.elementary-photos pantheon.elementary-screenshot pantheon.elementary-session-settings pantheon.elementary-settings-daemon pantheon.elementary-shortcut-overlay pantheon.elementary-tasks pantheon.elementary-terminal pantheon.elementary-videos pantheon.epiphany pantheon.evince pantheon.file-roller pantheon.gala pantheon.granite pantheon.pantheon-agent-geoclue2 pantheon.pantheon-agent-polkit pantheon.sideload pantheon.switchboard pantheon.switchboard-plug-a11y pantheon.switchboard-plug-about pantheon.switchboard-plug-applications pantheon.switchboard-plug-bluetooth pantheon.switchboard-plug-datetime pantheon.switchboard-plug-display pantheon.switchboard-plug-keyboard pantheon.switchboard-plug-mouse-touchpad pantheon.switchboard-plug-network pantheon.switchboard-plug-notifications pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-plug-pantheon-shell pantheon.switchboard-plug-power pantheon.switchboard-plug-printers pantheon.switchboard-plug-security-privacy pantheon.switchboard-plug-sharing pantheon.switchboard-plug-sound pantheon.switchboard-plug-wacom pantheon.switchboard-with-plugs pantheon.wingpanel pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-a11y pantheon.wingpanel-indicator-bluetooth pantheon.wingpanel-indicator-datetime pantheon.wingpanel-indicator-keyboard pantheon.wingpanel-indicator-network pantheon.wingpanel-indicator-nightlight pantheon.wingpanel-indicator-notifications pantheon.wingpanel-indicator-power pantheon.wingpanel-indicator-session pantheon.wingpanel-indicator-sound pantheon.wingpanel-with-indicators pantheon.xdg-desktop-portal-pantheon pdfpc plank regextester rhythmbox sequeler shotwell snippetpixie spice-up synapse taxi tilix tootle torrential vala-language-server valum vocal wingpanel-indicator-ayatana zile
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
