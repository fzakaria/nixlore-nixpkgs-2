From: "sullyj3" <sullyj3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.17.0 -> 0.18.0
Date: Sat, 30 Sep 2023 02:12:24 +0000
Message-ID: <255073.c1741631235@nixpkgs.nixlore.dev>
In-Reply-To: <255073@nixpkgs.nixlore.dev>
References: <255073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255073#issuecomment-1741631235
X-GitHub-Login: sullyj3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems strange that `nix run` doesn't include a mechanism for easily running a specific binary from a package of multiple binaries. At least you can do `nix shell nixpkgs#oil -c ysh`
