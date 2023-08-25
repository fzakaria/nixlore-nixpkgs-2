From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dae: add configFile option
Date: Fri, 25 Aug 2023 22:58:04 +0000
Message-ID: <251161.c1694015135@nixpkgs.nixlore.dev>
In-Reply-To: <251161@nixpkgs.nixlore.dev>
References: <251161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251161#issuecomment-1694015135
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can consider using the `configFile` text instead of `settingFile` to align with the [flake](https://github.com/daeuniverse/flake.nix/blob/e3c14efabd51904218dd24b5941c69698c26db4e/dae/module.nix#L68) nixosModule option?
