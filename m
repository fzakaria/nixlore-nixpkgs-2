From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex-oidc: 2.23.0 -> 2.27.0
Date: Wed, 13 Jan 2021 03:13:07 +0000
Message-ID: <109237.c759175835@nixpkgs.nixlore.dev>
In-Reply-To: <109237@nixpkgs.nixlore.dev>
References: <109237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109237#issuecomment-759175835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ahh, ok. What does adding `-s` do? Do you mean adding it to ldflags, where it would be akin to `--strip-all`?

It strips. Yes please add it so ldflags but as it as -s to easier grep for it
