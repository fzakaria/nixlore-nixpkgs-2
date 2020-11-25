From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: remove aarch64 as blocker, fixes #104550
Date: Wed, 25 Nov 2020 08:17:34 +0000
Message-ID: <104679.c733543450@nixpkgs.nixlore.dev>
In-Reply-To: <104679@nixpkgs.nixlore.dev>
References: <104679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104679#issuecomment-733543450
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  so the lagging doesn't seem that urgent (to me at least)

We offer the channel, so it should be reliable.

> Personally I think nixpkgs-unstable is a weird mix with limited use

We do have Nix on non-NixOS users, aside from Darwin. Or users on NixOS that want to run their system on stable and use "the latest" for other things.
