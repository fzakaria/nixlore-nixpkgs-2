From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: enable on aarch64-linux and disable on older x86s and non-linux
Date: Mon, 19 Sep 2022 15:05:11 +0000
Message-ID: <191808.c1251151179@nixpkgs.nixlore.dev>
In-Reply-To: <191808@nixpkgs.nixlore.dev>
References: <191808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191808#issuecomment-1251151179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 191808` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> Why is it not listing any package in `x86_64-linux`?

Probably because there are no rebuilds.

@ofborg eval
