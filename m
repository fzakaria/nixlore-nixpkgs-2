From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hplipWithPlugin
Date: Mon, 20 Feb 2023 11:10:21 +0000
Message-ID: <217291.c1436766707@nixpkgs.nixlore.dev>
In-Reply-To: <217291@nixpkgs.nixlore.dev>
References: <217291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217291#issuecomment-1436766707
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce:
```
nix build github:nixos/nixpkgs/master#hplipWithPlugin --impure --print-out-paths
/nix/store/ld8z3dqw9i4dhvqq2pz4d0npffc8hrc5-hplip-3.22.6
```
