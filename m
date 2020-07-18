From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial support for OpenRISC 1000
Date: Sat, 18 Jul 2020 02:12:52 +0000
Message-ID: <93368.c660407953@nixpkgs.nixlore.dev>
In-Reply-To: <93368@nixpkgs.nixlore.dev>
References: <93368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93368#issuecomment-660407953
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both fail with the same issue, so I don't know if any of them work yet. Noting here [that `CC=cc` is verbatim from the mainline newlib derivation](https://github.com/NixOS/nixpkgs/blob/36adeebde6cc1035f2f3a58a131376b2294f2f12/pkgs/development/misc/newlib/default.nix#L14-L17).
