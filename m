From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-wlr: 0.2.0 -> 0.3.0
Date: Wed, 28 Apr 2021 18:51:27 +0000
Message-ID: <120996.r647410088@nixpkgs.nixlore.dev>
In-Reply-To: <120996@nixpkgs.nixlore.dev>
References: <120996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120996#pullrequestreview-647410088
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aww, I wanted to do the update, but you beat me to it x)

Tested it on my desktop, and it works without issues. I quite like the fact that I can choose which monitor I'm screencasting now.

I'll have to make a PR for adding a NixOS module, to support the new config file.

Note that we also have #120879 in parallel, so you might have to rebase your changes depending on which PR gets merged first.

---

Result of `nix-review pr 120996` [1](https://github.com/Mic92/nix-review)

  1 package were built:
- xdg-desktop-portal-wlr

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
