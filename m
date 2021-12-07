From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.8 -> 0.0.8
Date: Tue, 07 Dec 2021 10:55:58 +0000
Message-ID: <148830.c987812073@nixpkgs.nixlore.dev>
In-Reply-To: <148830@nixpkgs.nixlore.dev>
References: <148830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148830#issuecomment-987812073
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the issue was in the `cabal` build file of `dconf2nix`; it was outdated. I created a new tag: https://github.com/gvolpe/dconf2nix/releases/tag/v0.0.10
