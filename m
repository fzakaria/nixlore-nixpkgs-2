From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Fri, 26 Feb 2021 02:33:32 +0000
Message-ID: <114297.c786368411@nixpkgs.nixlore.dev>
In-Reply-To: <114297@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#issuecomment-786368411
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also https://github.com/NixOS/nixpkgs/commit/8d2f71bda7d4e8e824b52a05b8b69fc7dcd75822 (and https://github.com/NixOS/nixpkgs/commit/00de971140c501a86879b8c4ee55b0ae57398820 + https://github.com/NixOS/nixpkgs/commit/7db0ae740114cd9a683abd77300a795ca24eb980 for `nix.perl-bindings` - a Perl package outside `perlPackages` - be recognizable by `perl.withPackages`)
