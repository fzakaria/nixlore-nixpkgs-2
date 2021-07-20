From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.33.0 -> 0.34.0
Date: Tue, 20 Jul 2021 11:28:17 +0000
Message-ID: <130760.c883317581@nixpkgs.nixlore.dev>
In-Reply-To: <130760@nixpkgs.nixlore.dev>
References: <130760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130760#issuecomment-883317581
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having trouble building 0.34.0 under Nix because of `zstd-sys`, which tries to bundle `zstd` as a submodule.
Described the situation in [nushell's relevant issue](https://github.com/nushell/nushell/issues/3772#issuecomment-883330578).
