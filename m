From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: use structural settings"
Date: Fri, 28 Jan 2022 00:42:03 +0000
Message-ID: <157077.c1023774066@nixpkgs.nixlore.dev>
In-Reply-To: <157077@nixpkgs.nixlore.dev>
References: <157077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157077#issuecomment-1023774066
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I wanted to check all the other options in qemu to see if there are other regressions before resubmitting the PR, but I can also submit a hotfix right now in the meantime.~~

This has been resolved as of https://github.com/NixOS/nixpkgs/pull/157080, I also verified other changes and didn't see any more errors(hopefully I didn't miss anything).
