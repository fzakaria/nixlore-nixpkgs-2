From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pytest-postgresql: init at 4.1.1
Date: Thu, 10 Aug 2023 13:01:01 +0000
Message-ID: <206074.c1673176446@nixpkgs.nixlore.dev>
In-Reply-To: <206074@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074#issuecomment-1673176446
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this @pbsds.

However, by now I've moved on to [poetry2nix](https://github.com/nix-community/poetry2nix) in favour of manually adding Python packages to nixpkgs (I was not aware of it at the time), and I suggest that whoever is interested in this PR does the same, to save work on maintaining nixpkgs.
