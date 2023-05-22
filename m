From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Mon, 22 May 2023 15:51:07 +0000
Message-ID: <233439.c1557469134@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1557469134
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other interesting question is... will Nix 2.13 receive backports for bugfixes (and patch-level releases) since it'll be used in NixOS for at least another 6 months?

We (the Nix team) never formally committed to anything, but it seems quite obvious that the version in Nixpkgs should get some form of LTS support (at least security issues, and bugfixes as much as reasonable)
