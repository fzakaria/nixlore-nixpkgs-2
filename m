From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: use which instead of patching with sed
Date: Fri, 11 Dec 2020 07:33:26 +0000
Message-ID: <102136.c743027792@nixpkgs.nixlore.dev>
In-Reply-To: <102136@nixpkgs.nixlore.dev>
References: <102136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102136#issuecomment-743027792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with 

```
unpacking sources
unpacking source archive /nix/store/rwnpam335zr38wdx5kv00w54d89l7fvh-oecore-x86_64-cortexa9hf-neon-toolchain-zero-gravitas-1.8-23.9.2019.sh
do not know how to unpack source archive /nix/store/rwnpam335zr38wdx5kv00w54d89l7fvh-oecore-x86_64-cortexa9hf-neon-toolchain-zero-gravitas-1.8-23.9.2019.sh
```
