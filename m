From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Tue, 13 Aug 2024 15:31:10 +0000
Message-ID: <208242.c2286540893@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2286540893
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage in meta _shadows_ free variables.
It was discussed before:

https://github.com/nix-community/nix-init/pull/292

https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242

https://github.com/NixOS/nixpkgs/issues/292468
