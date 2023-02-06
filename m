From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "wayland: mark as broken on darwin""
Date: Mon, 06 Feb 2023 09:32:20 +0000
Message-ID: <214895.c1418778859@nixpkgs.nixlore.dev>
In-Reply-To: <214895@nixpkgs.nixlore.dev>
References: <214895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214895#issuecomment-1418778859
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having an unofficial full-fledged Wayland package on macOS [in my repo](https://github.com/wegank/nur-packages/blob/main/pkgs/development/libraries/wayland/default.nix)

That's cool! I hope you can upstream it, as that would resolve all our problems here. :)

> I'll be happy to test `epoll-shim` on macOS, if you decide to use the latest git version.

That's exactly what I'll be doing, because the latest git commit is a build fix from me. :P
