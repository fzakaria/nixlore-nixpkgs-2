From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neil: Clojure tools not yet in expected location
Date: Sat, 30 Sep 2023 11:12:26 +0000
Message-ID: <258132.c1741742757@nixpkgs.nixlore.dev>
In-Reply-To: <258132@nixpkgs.nixlore.dev>
References: <258132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258132#issuecomment-1741742757
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/neil/default.nix#L26

@jlesquembre Should L26 be changed to babashka-unwrapped? Looks like babashka-unwrapped is not affected by this bug?
