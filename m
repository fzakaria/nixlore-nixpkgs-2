From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Sat, 27 Aug 2022 11:53:20 +0000
Message-ID: <185507.c1229178245@nixpkgs.nixlore.dev>
In-Reply-To: <185507@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#issuecomment-1229178245
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks grea, I like this design! In oldDDerivations, `generix.nix` can be exactly the same as it's here, everything that needs to be rewritten for each version is neatly in `default.nix`.
