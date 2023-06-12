From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 0.11.5 -> 0.11.6
Date: Mon, 12 Jun 2023 21:52:18 +0000
Message-ID: <231911.c1588155210@nixpkgs.nixlore.dev>
In-Reply-To: <231911@nixpkgs.nixlore.dev>
References: <231911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231911#issuecomment-1588155210
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some deeper digging, [a proper PHP builder for nixpkgs](https://github.com/NixOS/nixpkgs/pull/225401) is currently being developed, and likely the future instead of pulling in `composer2nix` to nixpkgs like i commented above.
