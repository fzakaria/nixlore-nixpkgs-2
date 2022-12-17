From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: revert a pair of upstream commits on i686
Date: Sat, 17 Dec 2022 18:57:01 +0000
Message-ID: <206582.c1356385457@nixpkgs.nixlore.dev>
In-Reply-To: <206582@nixpkgs.nixlore.dev>
References: <206582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206582#issuecomment-1356385457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random example fixed for me: `nix-build -QA pkgsi686Linux.nixosTests.locate` (on x86_64-linux NixOS)
