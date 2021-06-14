From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Mon, 14 Jun 2021 14:31:38 +0000
Message-ID: <126829.c860732678@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-860732678
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's somehow related to https://github.com/NixOS/nixpkgs/issues/49526 (although I imagine python3 uses callPackage).
