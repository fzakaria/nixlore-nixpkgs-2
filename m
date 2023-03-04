From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable dataframe support in nushell
Date: Sat, 04 Mar 2023 01:15:17 +0000
Message-ID: <210646.c1454316449@nixpkgs.nixlore.dev>
In-Reply-To: <210646@nixpkgs.nixlore.dev>
References: <210646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210646#issuecomment-1454316449
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found where `gitFull` is set up. It's an alias with some overrides :)
https://github.com/NixOS/nixpkgs/blob/48269da3158b02e6314ec6756333301311d9b759/pkgs/top-level/all-packages.nix#L1689
