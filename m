From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Photoprism
Date: Wed, 30 Mar 2022 19:59:49 +0000
Message-ID: <96043.c1083567658@nixpkgs.nixlore.dev>
In-Reply-To: <96043@nixpkgs.nixlore.dev>
References: <96043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96043#issuecomment-1083567658
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping to run it on my Pi, so here's a version with a modified libtensorflow derivation (see [tensorflow.nix](https://github.com/Misterio77/nix-config/blob/c6c37ec16711b6a717587d02c3eb0627aa388c70/pkgs/photoprism/tensorflow.nix)) I put together with support for both aarch64 and x86_64:

https://github.com/Misterio77/nix-config/tree/c6c37ec16711b6a717587d02c3eb0627aa388c70/pkgs/photoprism
