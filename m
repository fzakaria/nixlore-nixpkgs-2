From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: Fix tests on darwin
Date: Tue, 04 Jan 2022 19:08:26 +0000
Message-ID: <152728.c1005094488@nixpkgs.nixlore.dev>
In-Reply-To: <152728@nixpkgs.nixlore.dev>
References: <152728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152728#issuecomment-1005094488
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to see how many packages are going to need rebuilding, following a given package change?

https://github.com/NixOS/ofborg/blob/released/ofborg/src/outpaths.nix is the Nix code OfBorg uses for this.
