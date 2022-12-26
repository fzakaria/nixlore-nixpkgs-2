From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Temporarily disable build
Date: Mon, 26 Dec 2022 14:40:05 +0000
Message-ID: <207776.r1230126062@nixpkgs.nixlore.dev>
In-Reply-To: <207776@nixpkgs.nixlore.dev>
References: <207776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207776#pullrequestreview-1230126062
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A similar problem exists for `nixos-install-tools`.

I think we need someone to run `nix-diff` on the old and new derivation. (Thanks for writing that tool btw!)

I don't think we should remove this.
