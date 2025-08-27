From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Tube archivist
Date: Wed, 27 Aug 2025 10:35:24 +0000
Message-ID: <248397.c3227661294@nixpkgs.nixlore.dev>
In-Reply-To: <248397@nixpkgs.nixlore.dev>
References: <248397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248397#issuecomment-3227661294
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loading secrets from files natively would be nice but we can still read them at runtime ourselves.
E.g. `./nixos/modules/services/misc/renovate.nix`


The upstream GH isn't taking new FR tickets but it's something to maybe discuss in the Discord. Or a relatively simple change to just make a PR (or maintain as a patch only because it's basic and that file probably wont change much).
