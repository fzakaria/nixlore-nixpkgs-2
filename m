From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RFC] types.listOf: actually validate the contents
Date: Mon, 11 Apr 2022 18:21:21 +0000
Message-ID: <168295.c1095396914@nixpkgs.nixlore.dev>
In-Reply-To: <168295@nixpkgs.nixlore.dev>
References: <168295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168295#issuecomment-1095396914
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aww, this is all I get from nixpkgs-review:

Result of `nixpkgs-review pr 168295` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

I think it'll only be in the modules, which probably requires running (some) nixos tests.

Anyway, +1 from me, seems like a good idea to check this.
