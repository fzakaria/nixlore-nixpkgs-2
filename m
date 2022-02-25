From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 14:20:46 +0000
Message-ID: <161812.c1050893505@nixpkgs.nixlore.dev>
In-Reply-To: <161812@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#issuecomment-1050893505
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's better to do this in the `nix-static` package in the `nix` flake? Because that's what we release.
