From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commitizen: 2.37.0 -> 2.38.0, tomlkit: 0.11.4 -> 0.11.6
Date: Fri, 16 Dec 2022 22:49:46 +0000
Message-ID: <206462.c1355747120@nixpkgs.nixlore.dev>
In-Reply-To: <206462@nixpkgs.nixlore.dev>
References: <206462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206462#issuecomment-1355747120
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will close the PR, it should go to staging branch because of tomlkit upgrade which rebuilds a large number of Nix packages.

The tomlkit upgrade is required to upgrade commitizen too :/
