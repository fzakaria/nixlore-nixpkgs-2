From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Puddletag fails to run
Date: Fri, 27 Jan 2023 02:54:12 +0000
Message-ID: <212738.c1405954425@nixpkgs.nixlore.dev>
In-Reply-To: <212738@nixpkgs.nixlore.dev>
References: <212738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212738#issuecomment-1405954425
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s definitely an impurity somewhere - it’s working perfectly fine here.

I hadn’t used it in a while, but it runs with `nix run nixpkgs#puddletag' as well as from my slightly outdated `nixos-unstable` currently on this machine.
