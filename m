From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Mon, 26 Dec 2022 03:44:01 +0000
Message-ID: <207764.c1364851703@nixpkgs.nixlore.dev>
In-Reply-To: <207764@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#issuecomment-1364851703
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Resolved, there is a reference but because the file is so big GitHub search tricked me - seems like it was added in a commit without the name in it.

~~I'm sorry to ask but I was about to make a PR myself (with copying the shellcheck in haskell-modules) and trying to figure out how this solution works/why as I can't find any reference on `ShellCheck_0_9_0` so what I found out so far it seems parsed like "Package_Version" but isn't there any hash to maintain/compare? Is this Nix-Haskell specific and are there some more docs I can read about this?~~
