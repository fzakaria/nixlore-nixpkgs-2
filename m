From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Fri, 05 Aug 2022 10:07:12 +0000
Message-ID: <181180.c1206277602@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#issuecomment-1206277602
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix is a very important tool here.

There's a conflict of interest here. Nixpkgs contributors need multiple versions, whereas Nix developers only want to bother with as few versions as possible. Although we should listen to upstream but we should act in the interest of Nixpkgs users and maintainers.

> > unless there is a compelling reason to do so.

> i need nix 2.7 as workaround for NixOS/nix#6572 (milestone: nix 2.11)

Voila.

I support the reversal of the removals.
