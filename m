From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.arp: 2.3.1 -> 2.3.2
Date: Sat, 12 Jun 2021 12:42:51 +0000
Message-ID: <125887.c860048417@nixpkgs.nixlore.dev>
In-Reply-To: <125887@nixpkgs.nixlore.dev>
References: <125887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125887#issuecomment-860048417
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that mirage-random on CheckInputs was duplicated. (It showed up on reorder.)
> But I can do no reorder. That is always easier. :-)

I saw that and it's well spotted, but with the reorder it took me a minute of staring at the diff to figure it out…
