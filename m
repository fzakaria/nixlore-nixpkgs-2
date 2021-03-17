From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 12
Date: Wed, 17 Mar 2021 17:51:14 +0000
Message-ID: <116629.c801287228@nixpkgs.nixlore.dev>
In-Reply-To: <116629@nixpkgs.nixlore.dev>
References: <116629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116629#issuecomment-801287228
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads-up, we have
> pkgs/top-level/all-packages.nix:    llvm = llvm_10;

Should that transition to `llvm_11`?
