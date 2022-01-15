From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ddclient: make nsupdate protocol usuable
Date: Sat, 15 Jan 2022 06:17:34 +0000
Message-ID: <154124.c1013622533@nixpkgs.nixlore.dev>
In-Reply-To: <154124@nixpkgs.nixlore.dev>
References: <154124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154124#issuecomment-1013622533
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just FYI so that you know: I am the more or less the upstream (core) maintainer of ddclient as of yesterday.

dual-stack support please :)
For this reason I had to use this code instead: https://github.com/Mic92/dotfiles/blob/1348780fa97092731f0b2f483580c8cbd9eff213/nixos/modules/ip-update.nix#L29
