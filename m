From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: 4.0 -> 4.1
Date: Mon, 17 May 2021 18:37:00 +0000
Message-ID: <123044.r661287442@nixpkgs.nixlore.dev>
In-Reply-To: <123044@nixpkgs.nixlore.dev>
References: <123044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123044#pullrequestreview-661287442
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/123044

2 packages marked as broken and skipped:
spring springLobby

1 package failed to build:
public-inbox

31 packages built:
adapta-gtk-theme almanah asciidoc-full asciidoc-full-with-plugins btrbk ccache ccacheStdenv ccacheWrapper chrome-gnome-shell clevis disorderfs evolution evolution-ews evolutionWithPlugins gnome.gnome-session gnome.gnome-shell gnome.gnome-terminal gnome.gnome-tweaks gnome.pomodoro gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.night-theme-switcher highlight ikiwiki rep luksmeta pantheon.elementary-session-settings phosh ranger tang udiskie
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
