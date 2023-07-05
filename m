From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grammatical Framework
Date: Wed, 05 Jul 2023 10:28:28 +0000
Message-ID: <236861.c1621481103@nixpkgs.nixlore.dev>
In-Reply-To: <236861@nixpkgs.nixlore.dev>
References: <236861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236861#issuecomment-1621481103
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that you would want to start with packages for core and rgl first and go from there, reviewers will help hammer it out when you open a PR. You're going to want to make sure you add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix so that you can list yourself as the maintainer for those packages. Beside that, pretty much everything you need to know can be found in https://github.com/NixOS/nixpkgs/blob/023b1df882979a413a3f7e2009424db30d51a0fe/CONTRIBUTING.md and https://nixos.org/manual/nixpkgs/unstable/ if you look hard enough.
