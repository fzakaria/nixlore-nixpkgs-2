From: "ljubitje" <ljubitje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: Auto-Type feature not available
Date: Sun, 20 Jul 2025 11:15:01 +0000
Message-ID: <94715.c3094450597@nixpkgs.nixlore.dev>
In-Reply-To: <94715@nixpkgs.nixlore.dev>
References: <94715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94715#issuecomment-3094450597
X-GitHub-Login: ljubitje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autotype seems to be working on X11. I have not tested it, but I keep reading that is why people stay on X11.

> That is why I still run an X11 session with keepass2 after finding out, that autotype does not work with wayland.
(https://github.com/keepassxreboot/keepassxc/issues/2281#issuecomment-2960256672)

Also the workarounds I found seem to suggest the X11 is fine.

As for the official Wayland support, no, it is not supported yet.
The related PR is still pending. https://github.com/keepassxreboot/keepassxc/pull/10905 #
