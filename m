From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glicko: unbreak
Date: Thu, 21 Jan 2021 00:13:55 +0000
Message-ID: <110161.r572800325@nixpkgs.nixlore.dev>
In-Reply-To: <110161@nixpkgs.nixlore.dev>
References: <110161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110161#pullrequestreview-572800325
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Prillan Can you rebase this on the `haskell-updates` branch (and make sure to change the base branch here on GitHub as well)?

After you make this change, I'll merge in this PR.

-------------------------------

We generally try to make most Haskell-related changes to the `haskell-updates` branch.  That branch gets merged into `master` about once a week.  Here's the next PR that will get merged into master, in case you want to follow progress: https://github.com/NixOS/nixpkgs/pull/109474
