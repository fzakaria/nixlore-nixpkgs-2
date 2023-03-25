From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 25 Mar 2023 15:39:30 +0000
Message-ID: <218870.c1483853344@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1483853344
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reachable warnings in Nixpkgs? Nah, forbidden

Ah wait, you mean with making these not reachable by enumeration… 

I still think a full release cycle might be better to wait… (why I like Common Lisp ecosystem: in half a year, not much will break)

Also, this change is then followed by renaming lispPackages and adding the new version, right?
