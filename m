From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use consistently user alice for examples
Date: Fri, 05 Aug 2022 11:55:56 +0000
Message-ID: <183361.c1206363751@nixpkgs.nixlore.dev>
In-Reply-To: <183361@nixpkgs.nixlore.dev>
References: <183361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183361#issuecomment-1206363751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is one file where i lift jane and joe because it seem that alice and bob are used differently:
> https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/nginx-auth.nix

That's weird. Those are passwords. Maybe replace those by some random characters?
