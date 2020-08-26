From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.dhall-nix
Date: Wed, 26 Aug 2020 00:30:33 +0000
Message-ID: <96093.r475072307@nixpkgs.nixlore.dev>
In-Reply-To: <96093@nixpkgs.nixlore.dev>
References: <96093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96093#pullrequestreview-475072307
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks good, but one last request.

Can you target the `haskell-updates` branch instead of `master`?  We generally like Haskell-related PRs to go into the `haskell-updates` branch instead of `master`.
