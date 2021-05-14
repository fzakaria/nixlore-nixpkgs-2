From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.granite: 5.5.0 -> 6.0.0
Date: Fri, 14 May 2021 19:30:08 +0000
Message-ID: <123012.c841457438@nixpkgs.nixlore.dev>
In-Reply-To: <123012@nixpkgs.nixlore.dev>
References: <123012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123012#issuecomment-841457438
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123012` at 775afdc6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- envelope <https://gist.github.com/1e296cd952d97de08019de5d56e1f139>
- notes-up <https://gist.github.com/faafb05dfcdd864c32719ee3777f0987>
- pantheon.notes-up <https://gist.github.com/addaa367bbad89ea6bf5170abd7b57e6>
- vocal <https://gist.github.com/dd6ac2c6dacc8ded2831ec7f3a1b5d90>

  77 packages built successfully:

- aesop
- agenda
- akira-unstable
- appeditor
- bookworm
- cipher
- ephemeral
- fondo
- formatter
- hashit
- ideogram
- khronos
- minder
- monitor
- nasc
- notejot
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-feedback
- pantheon.elementary-files
- pantheon.elementary-greeter
- pantheon.elementary-music
- pantheon.elementary-notifications
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-screenshot-tool
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-terminal
- pantheon.elementary-videos
- pantheon.gala
- pantheon.granite
- pantheon.pantheon-agent-polkit
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- ping
- quilter
- regextester
- sequeler
- snippetpixie
- spice-up
- taxi
- torrential

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123012` at 775afdc6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- envelope <https://gist.github.com/1803f4a3ba7ef3f75f58a57b38cb60e1>
- notes-up <https://gist.github.com/fe8a7f64d7ed2ec897db01f7b1d573ff>
- pantheon.notes-up <https://gist.github.com/51536185712ed205afa13de9224c78c1>
- vocal <https://gist.github.com/0236701093230349ad34953da6091817>

  82 packages built successfully:

- aesop
- agenda
- akira-unstable
- appeditor
- bookworm
- cipher
- elementary-planner
- ephemeral
- fondo
- formatter
- hashit
- ideogram
- khronos
- minder
- monitor
- nasc
- notejot
- olifant
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-feedback
- pantheon.elementary-files
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-music
- pantheon.elementary-notifications
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-screenshot-tool
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-terminal
- pantheon.elementary-videos
- pantheon.gala
- pantheon.granite
- pantheon.pantheon-agent-polkit
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- ping
- quilter
- regextester
- sequeler
- snippetpixie
- spice-up
- taxi
- timetable
- tootle
- torrential

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/granite/default.nix:73:5:
```
   |
73 |     maintainers = pantheon.maintainers;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
