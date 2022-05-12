From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercury: 20.06.1 -> 22.01.1
Date: Thu, 12 May 2022 13:04:04 +0000
Message-ID: <172261.r970812592@nixpkgs.nixlore.dev>
In-Reply-To: <172261@nixpkgs.nixlore.dev>
References: <172261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172261#pullrequestreview-970812592
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Maybe we should mention the upgrade in the release notes (`nixos/doc/manual/release-notes/rl-2205.section.md`) since there are [some breaking changes](https://dl.mercurylang.org/release/release-notes-22.01.html)?

The upgrade also fix one of the failures of ZHF #172160 cc @NixOS/nixos-release-managers

Result of `nixpkgs-review pr 172261` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mercury
- notmuch-bower
