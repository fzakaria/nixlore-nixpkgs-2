From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix cross compilation of derivations defined in NixOS via pkgs
Date: Sat, 10 Sep 2022 22:10:45 +0000
Message-ID: <190358.c1242811958@nixpkgs.nixlore.dev>
In-Reply-To: <190358@nixpkgs.nixlore.dev>
References: <190358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190358#issuecomment-1242811958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You do not need to add `buildPackages`, but you have to put `vector` into `nativeBuildInputs`.

Would you be so kind to add a fix for this to this PR? Otherwise with my limited knowledge I think this sounds good.
