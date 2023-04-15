From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sat, 15 Apr 2023 21:55:41 +0000
Message-ID: <226355.c1509985844@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1509985844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to on fe2ecaf using the following instructions:

1. Run `nix run github:NixOS/nixpkgs/29176972b4be60f7d3eb3101f696c99f2e6ada57#gnome.gnome-boxes` in GNOME Terminal.
2. Click the _Create new virtual machine_ button in the header bar.
3. In the menu, click _Download OS_.
4. Click _Debian 11 x86_64 (netinst)_ item.

No crash occurs.

I am running XOrg session.

Could you provide stack trace and journal log/console output?
