From: "abeforgit" <abeforgit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains JDK does not support JCEF
Date: Tue, 10 Jan 2023 17:06:50 +0000
Message-ID: <160468.c1377579982@nixpkgs.nixlore.dev>
In-Reply-To: <160468@nixpkgs.nixlore.dev>
References: <160468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1377579982
X-GitHub-Login: abeforgit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes it does still work, here's a link to my (quite cursed, be warned) nixos config:
https://github.com/abeforgit/nixos-config

i've added a package for the jdk, which I then import and use in an overlay here https://github.com/abeforgit/nixos-config/blob/6c54ca7a5931e317a0a01fa469de9e05e755ec74/flake.nix#L92


there is also [this pr](https://github.com/NixOS/nixpkgs/pull/196738) which seems almost ready to be merged
