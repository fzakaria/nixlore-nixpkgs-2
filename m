From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] autoconf: 2.69 -> 2.70
Date: Wed, 30 Dec 2020 23:31:59 +0000
Message-ID: <106663.c752790026@nixpkgs.nixlore.dev>
In-Reply-To: <106663@nixpkgs.nixlore.dev>
References: <106663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106663#issuecomment-752790026
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider being able to build a minimal nixos image for aarch64, from a x86_64 workstation somewhat important.

As written, autoconf had no release for some years, we don't need to rush merging this to master, but can block until we don't break cross.
