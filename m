From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.granite: 5.5.0 -> 6.0.0
Date: Mon, 17 May 2021 22:10:58 +0000
Message-ID: <123012.r661465321@nixpkgs.nixlore.dev>
In-Reply-To: <123012@nixpkgs.nixlore.dev>
References: <123012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123012#pullrequestreview-661465321
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
gui launches fine

```
https://github.com/NixOS/nixpkgs/pull/123012

4 packages failed to build:
envelope notes-up pantheon.notes-up vocal

82 packages built:
aesop agenda akira-unstable appeditor bookworm cipher elementary-planner ephemeral fondo formatter hashit ideogram khronos minder monitor nasc notejot olifant pantheon.appcenter pantheon.elementary-calculator pantheon.elementary-calendar pantheon.elementary-camera pantheon.elementary-capnet-assist pantheon.elementary-code pantheon.elementary-feedback pantheon.elementary-files pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-music pantheon.elementary-notifications pantheon.elementary-onboarding pantheon.elementary-photos pantheon.elementary-screenshot-tool pantheon.elementary-session-settings pantheon.elementary-shortcut-overlay pantheon.elementary-terminal pantheon.elementary-videos pantheon.gala pantheon.granite pantheon.pantheon-agent-polkit pantheon.sideload pantheon.switchboard pantheon.switchboard-plug-a11y pantheon.switchboard-plug-about pantheon.switchboard-plug-applications pantheon.switchboard-plug-bluetooth pantheon.switchboard-plug-datetime pantheon.switchboard-plug-display pantheon.switchboard-plug-keyboard pantheon.switchboard-plug-mouse-touchpad pantheon.switchboard-plug-network pantheon.switchboard-plug-notifications pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-plug-pantheon-shell pantheon.switchboard-plug-power pantheon.switchboard-plug-printers pantheon.switchboard-plug-security-privacy pantheon.switchboard-plug-sharing pantheon.switchboard-plug-sound pantheon.switchboard-with-plugs pantheon.wingpanel pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-bluetooth pantheon.wingpanel-indicator-datetime pantheon.wingpanel-indicator-keyboard pantheon.wingpanel-indicator-network pantheon.wingpanel-indicator-nightlight pantheon.wingpanel-indicator-notifications pantheon.wingpanel-indicator-power pantheon.wingpanel-indicator-session pantheon.wingpanel-indicator-sound pantheon.wingpanel-with-indicators ping quilter regextester sequeler snippetpixie spice-up taxi timetable tootle torrential
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
