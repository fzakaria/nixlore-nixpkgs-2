From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Tue, 21 Sep 2021 20:31:18 +0000
Message-ID: <138407.c924361145@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-924361145
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went ahead and documented the changed workflow with this PR since I believe it make reviewing easier:

* [Backporting documentation for contributors](https://github.com/NixOS/nixpkgs/blob/haskell-nixpkgs-manual/doc/languages-frameworks/haskell.section.md#backporting-sec-haskell-backporting) (#126674)
* [Branch-off bits to remember for Haskell maintainers](https://github.com/sternenseemann/nixpkgs/blob/haskell-branch-off-docs/pkgs/development/haskell-modules/HACKING.md#things-to-do-after-branch-off) (#138831)

Documentation is in different PRs due to branching troubles.
