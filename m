From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setxkblayout can't load el layout after xorg update
Date: Fri, 21 Jul 2023 14:23:54 +0000
Message-ID: <244676.c1645675520@nixpkgs.nixlore.dev>
In-Reply-To: <244676@nixpkgs.nixlore.dev>
References: <244676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244676#issuecomment-1645675520
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.archlinux.org/title/Xorg/Keyboard_configuration
of course I find out about `localectl list-x11-keymap-layouts` a moment after opening the bug.
There's a gr layout which works now. Where did `el` go? :thinking:
