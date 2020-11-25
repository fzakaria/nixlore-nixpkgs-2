From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: remove aarch64 as blocker, fixes #104550
Date: Wed, 25 Nov 2020 08:19:48 +0000
Message-ID: <104679.c733544635@nixpkgs.nixlore.dev>
In-Reply-To: <104679@nixpkgs.nixlore.dev>
References: <104679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104679#issuecomment-733544635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't recommend `nixpkgs-unstable` to Linux users even if they don't use NixOS, but perhaps it's just personal preference.  I feel that the basic NixOS tests check also the packages themselves.

Still, I do agree that we should improve the situation.
