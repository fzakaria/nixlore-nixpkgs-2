From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XKB extraLayouts: Makefile.am: No such file or directory
Date: Sun, 16 Jul 2023 19:24:55 +0000
Message-ID: <243837.c1637170869@nixpkgs.nixlore.dev>
In-Reply-To: <243837@nixpkgs.nixlore.dev>
References: <243837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243837#issuecomment-1637170869
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breakage happened with #241220 with the update of `xkeyboardconfig` as they have switched to the meson build system.
