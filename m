From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc96.foundation: remove build patch
Date: Thu, 06 Jul 2023 07:49:20 +0000
Message-ID: <241829.c1623159359@nixpkgs.nixlore.dev>
In-Reply-To: <241829@nixpkgs.nixlore.dev>
References: <241829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241829#issuecomment-1623159359
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl Could you rebase this on `haskell-updates`?  We generally ask all Haskell-related changes go to that branch.

Although keep in mind that branch has now been updated to LTS-21, and there are some Haskell packages that still aren't compiling.
