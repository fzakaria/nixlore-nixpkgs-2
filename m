From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Sat, 17 Aug 2024 18:22:23 +0000
Message-ID: <102542.c2294934590@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-2294934590
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As one of the plasma maintainers, we only want people to choose wayland for 6 and xorg for 5.

This is news to me! Haven't been maintaining much recently but I've been running 6 with X on one of my systems because kwin wayland's still unusably bad for windowed gaming where latency matters. If it breaks I would expect to try to fix it and I'd prefer not to intentionally remove support for it.

Treating it as off the beaten path/at your own risk seems reasonable.
