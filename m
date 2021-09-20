From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa (+stdenv / meson): fix cross-compilation support w/ llvm
Date: Mon, 20 Sep 2021 15:16:37 +0000
Message-ID: <138569.r758771709@nixpkgs.nixlore.dev>
In-Reply-To: <138569@nixpkgs.nixlore.dev>
References: <138569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138569#pullrequestreview-758771709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks OK to me.  I tested `nix build -f. pkgsCross.aarch64-multiplatform.mesa mesa`

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
