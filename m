From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add myself as maintainer for a few pkgs
Date: Wed, 17 Feb 2021 02:01:49 +0000
Message-ID: <113322.c780243475@nixpkgs.nixlore.dev>
In-Reply-To: <113322@nixpkgs.nixlore.dev>
References: <113322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113322#issuecomment-780243475
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, there was a merge conflict from https://github.com/NixOS/nixpkgs/pull/113320.  I tried to fix it up with the GitHub UI so that @sternenseemann wouldn't have to do it, but that appears to have caused the merge commit.

I then couldn't force push to @sternenseemann's branch to fix the situation.

I ended up just directly committing this PR to the `haskell-updates` branch:

- 935d5df1c10f7840 (this change)
- d34725d7f70bc9 (merge commit)
