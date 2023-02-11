From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Sat, 11 Feb 2023 23:29:25 +0000
Message-ID: <215582.c1426898313@nixpkgs.nixlore.dev>
In-Reply-To: <215582@nixpkgs.nixlore.dev>
References: <215582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215582#issuecomment-1426898313
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` produced some failures on my machine, but I was able to reproduce all of those build failures against nixpkgs without this PR so they must all be broken packages for my architecture to begin with.
