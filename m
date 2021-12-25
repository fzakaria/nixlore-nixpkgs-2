From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sat, 25 Dec 2021 11:56:38 +0000
Message-ID: <150285.c1001008568@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#issuecomment-1001008568
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 150285` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- multimc

---

LGTM, MultiMC works great, thank you for this patch!

Two questions:
 - If we rename MultiMC to DevLauncher in Nixpkgs, can we distribute it in Hydra?
 - Is there a compilation option to set `devlauncher.conf` name back to `multimc.conf`?
