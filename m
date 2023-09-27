From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.argon2-cff-bindings: fix cross compilation for ARMv7
Date: Wed, 27 Sep 2023 22:18:56 +0000
Message-ID: <254657.c1738171297@nixpkgs.nixlore.dev>
In-Reply-To: <254657@nixpkgs.nixlore.dev>
References: <254657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254657#issuecomment-1738171297
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs!

LGTM, but you should [target the `staging` branch](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging), and remember to set the pr to draft while doing so until ofborg is happy
