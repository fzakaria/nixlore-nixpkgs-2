From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim wrapper improvements
Date: Sun, 27 Mar 2022 19:58:21 +0000
Message-ID: <164994.c1080007950@nixpkgs.nixlore.dev>
In-Reply-To: <164994@nixpkgs.nixlore.dev>
References: <164994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994#issuecomment-1080007950
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue looks LGTM. The release notes about `executableName` raised more questions than answers for me: why do we need an  executableName ? to distinguish between gvim and vim because both are not installed in parallel ? 
Also I dont use vim (only neovim) so I would prefer people that acually use these nix expressions to review.
