From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Mon, 16 Nov 2020 22:30:45 +0000
Message-ID: <103941.r531840648@nixpkgs.nixlore.dev>
In-Reply-To: <103941@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#pullrequestreview-531840648
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get now:

```
hash mismatch in fixed-output derivation '/nix/store/6xjdlcbfv2wckgmv8jy0vnwrpfiwwx3l-source':
  wanted: sha256:0hi9w1fsnazlr0vvxdr3alsdb8m1vjjfp5zhmlz4kyyxhsy3bc33
  got:    sha256:1wyzx4fxbyd0mvf3x4p7crcnp38hgfr4zd3cc40nk9c0c51awplv
cannot build derivation '/nix/store/hn1f0rnw3fgvd583nkqawpwprpzsk6z3-cura-4.8.0.drv': 1 dependencies couldn't be built
```
