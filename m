From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Fri, 20 Jan 2023 00:11:51 +0000
Message-ID: <163617.c1397768255@nixpkgs.nixlore.dev>
In-Reply-To: <163617@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#issuecomment-1397768255
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[flake-parts `perSystem`](https://flake.parts/options/flake-parts.html#opt-perSystem) is one. It's for modeling anything that's a function of `system`, as used by the new Nix Flakes CLI.
