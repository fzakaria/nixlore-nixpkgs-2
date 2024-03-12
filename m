From: "genebean" <genebean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password doesn't work on Darwin / macOS
Date: Tue, 12 Mar 2024 10:46:20 +0000
Message-ID: <254944.c1991345451@nixpkgs.nixlore.dev>
In-Reply-To: <254944@nixpkgs.nixlore.dev>
References: <254944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254944#issuecomment-1991345451
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm installing all applications that would normally go in /Applications via [nix-homebrew](https://github.com/zhaofengli/nix-homebrew). In the case of 1Password, I'm installing the [cask](https://github.com/genebean/dots/blob/35064d0134b034df879d328955582ff2c480d62a/modules/system/common/all-darwin.nix#L40). The Safari plugin is via [MAS](https://github.com/genebean/dots/blob/35064d0134b034df879d328955582ff2c480d62a/modules/system/common/all-darwin.nix#L75) (still using nix-homebrew)
