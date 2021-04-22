From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: deduplicate by using haskellPackages
Date: Thu, 22 Apr 2021 19:00:18 +0000
Message-ID: <120237.c825107258@nixpkgs.nixlore.dev>
In-Reply-To: <120237@nixpkgs.nixlore.dev>
References: <120237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120237#issuecomment-825107258
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks good! Could you also update your commit message? “wstunnel: remove” is not really accurate anymore. If you feel like it, you can also add yourself as a maintainer for `wstunnel` via `configuration-hackage2nix.yaml` (but you don't have to!).
