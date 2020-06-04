From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.ghcide: 0.1.0 -> 0.2.0 (fix build)
Date: Thu, 04 Jun 2020 01:37:14 +0000
Message-ID: <89447.c638549320@nixpkgs.nixlore.dev>
In-Reply-To: <89447@nixpkgs.nixlore.dev>
References: <89447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89447#issuecomment-638549320
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Last friday @peti said, that he is totally open for others to also run the hackage-packages.nix update. So I thought this is fine.

I saw him rebasing all updates together before merging into master so maybe I should do it into it's own commit with the standard commit-message that `./update-nixpkgs.sh` generates?

I think doing PRs like this is better for testing. But we can stick with the other way if that‘s preferred.

EDIT: Anyways I removed it, because I prefer this PR to be merged quickly.
