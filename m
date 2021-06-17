From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross-compilation
Date: Thu, 17 Jun 2021 10:35:21 +0000
Message-ID: <126912.c863128493@nixpkgs.nixlore.dev>
In-Reply-To: <126912@nixpkgs.nixlore.dev>
References: <126912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126912#issuecomment-863128493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A pkgsCross.aarch64-multiplatform.libvpx build for me.
