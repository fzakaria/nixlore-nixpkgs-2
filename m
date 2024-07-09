From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: support nix2container format
Date: Tue, 09 Jul 2024 12:40:45 +0000
Message-ID: <175486.c2217594845@nixpkgs.nixlore.dev>
In-Reply-To: <175486@nixpkgs.nixlore.dev>
References: <175486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175486#issuecomment-2217594845
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be really good, I haven't looked into the details. But would be nice to have this as part of the native nixpkgs tooling.

Is it mainly about supporting the manifest/skopeo integration or do we want to go deeper and support the layering functionality that is supported in `nix2container`? I am currently using that and it is pretty neat.
