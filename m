From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] haskellPackages: update stackage and hackage
Date: Tue, 19 Jul 2022 22:14:55 +0000
Message-ID: <182019.c1189604534@nixpkgs.nixlore.dev>
In-Reply-To: <182019@nixpkgs.nixlore.dev>
References: <182019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182019#issuecomment-1189604534
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks cabal2nix because the new version 2.19 depends on distribution-nixpkgs >=1.7
