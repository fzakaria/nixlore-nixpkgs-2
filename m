From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Sun, 05 Mar 2023 23:37:47 +0000
Message-ID: <195511.c1455245844@nixpkgs.nixlore.dev>
In-Reply-To: <195511@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#issuecomment-1455245844
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may include my nixops test patch, although I'd prefer a simple stand-alone test that doesn't involve a specific deployment tool, but just NixOS.

[0001-nixosTests.nixops.unstable.legacyNetwork-Use-system..patch.txt](https://github.com/NixOS/nixpkgs/files/10893242/0001-nixosTests.nixops.unstable.legacyNetwork-Use-system.patch.txt)

Refs
 - https://github.com/NixOS/nixpkgs/issues/180529
