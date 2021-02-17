From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: set HOMEBREWDIR on macOS
Date: Wed, 17 Feb 2021 20:29:29 +0000
Message-ID: <112441.c780833212@nixpkgs.nixlore.dev>
In-Reply-To: <112441@nixpkgs.nixlore.dev>
References: <112441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112441#issuecomment-780833212
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like having tools not implicitly look in impure locations is a feature, most nix tooling will only look in nix locations unless configured to do otherwise at runtime.
