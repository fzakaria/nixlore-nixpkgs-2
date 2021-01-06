From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spamassassin: 3.4.3 -> 3.4.4
Date: Wed, 06 Jan 2021 20:03:24 +0000
Message-ID: <108559.c755609080@nixpkgs.nixlore.dev>
In-Reply-To: <108559@nixpkgs.nixlore.dev>
References: <108559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108559#issuecomment-755609080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108559` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- almanah: log was empty
- evolution-ews: log was empty
- gnome3.evolution: log was empty

1 package built:

- spamassassin

My machine has no big-parallel to build evolution.
