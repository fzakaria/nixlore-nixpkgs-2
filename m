From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] subversion: add patch for CVE-2020-17525
Date: Mon, 26 Apr 2021 10:16:00 +0000
Message-ID: <120702.c826709143@nixpkgs.nixlore.dev>
In-Reply-To: <120702@nixpkgs.nixlore.dev>
References: <120702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120702#issuecomment-826709143
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120702` at 127849d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python27Packages.pysvn
- rabbitvcs

  2 packages skipped due to time constraints:

- git-doc (gitAndTools.git-doc)
- gitFull (gitAndTools.gitFull)

  19 packages built successfully:

- cabal2nix
- dep2nix
- gitSVN (gitAndTools.gitSVN)
- gitAndTools.svn-all-fast-export (gitAndTools.svn_all_fast_export)
- svn2git (gitAndTools.svn2git)
- hydra-migration
- hydra-unstable
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- perl530Packages.SVNSimple
- perl532Packages.SVNSimple
- rapidsvn
- subversion
- subversionClient
- svnfs
- urjtag
- vcstool
- ydiff

--------

Result of `nixpkgs-review pr 120702` at 127849d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python27Packages.pysvn
- rabbitvcs

  1 package skipped due to time constraints:

- git-doc (gitAndTools.git-doc)

  19 packages built successfully:

- cabal2nix
- dep2nix
- gitFull (gitAndTools.gitFull)
- gitSVN (gitAndTools.gitSVN)
- gitAndTools.svn-all-fast-export (gitAndTools.svn_all_fast_export)
- svn2git (gitAndTools.svn2git)
- hydra-migration
- hydra-unstable
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- perl530Packages.SVNSimple
- perl532Packages.SVNSimple
- subversion
- subversionClient
- svnfs
- urjtag
- vcstool
- ydiff
