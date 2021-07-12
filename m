From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: Fix typo in the comments
Date: Mon, 12 Jul 2021 04:40:26 +0000
Message-ID: <129988.c877965184@nixpkgs.nixlore.dev>
In-Reply-To: <129988@nixpkgs.nixlore.dev>
References: <129988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129988#issuecomment-877965184
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/rebase haskell-updates

_edit_: Hmm, it looks like the rebase action doesn't work anymore.

----------------------------------------

@unclechu Thanks for this fix!

We generally try to send haskell-related changes to the `haskell-updates` branch (which you can track in PRs like https://github.com/NixOS/nixpkgs/pull/129606).

I've cherry-picked this fix as 707671dae25 on that branch.
