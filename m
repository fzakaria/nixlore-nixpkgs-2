From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OfBorg does not run nix-build -A tests
Date: Mon, 17 May 2021 21:35:50 +0000
Message-ID: <123369.c842657348@nixpkgs.nixlore.dev>
In-Reply-To: <123369@nixpkgs.nixlore.dev>
References: <123369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123369#issuecomment-842657348
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I might be wrong, but it seems to queue the builds based on commit titles. I'm not even sure whether builders share a cache other than the cache.nixos.org.

cc @cole-h @grahamc
