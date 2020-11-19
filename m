From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Update Haskell package set to Stackage Nightly (plus other fixes)
Date: Thu, 19 Nov 2020 01:36:36 +0000
Message-ID: <103740.c730066209@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-730066209
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`streamly-0.7.2` doesn't compile with `primitive-0.7.1` (even after jailbreak) (hence `pkgs.nix-linter` is broken)

PR here https://github.com/NixOS/nixpkgs/pull/104232
