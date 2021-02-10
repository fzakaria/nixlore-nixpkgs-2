From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.7 -> 1.7.8
Date: Wed, 10 Feb 2021 20:58:19 +0000
Message-ID: <110374.c777031193@nixpkgs.nixlore.dev>
In-Reply-To: <110374@nixpkgs.nixlore.dev>
References: <110374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110374#issuecomment-777031193
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> haxe 4.0.x and 4.1.x need extlib 1.7.7 but haxe 4.2.0 needs extlib 1.7.8
> it seems that we need both

Maybe the upstream patches would apply cleanly on the older versions? Then we wouldn't need to keep two extlib versions around.
