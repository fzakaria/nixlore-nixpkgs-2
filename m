From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Sat, 16 Jan 2021 10:56:03 +0000
Message-ID: <109479.c761543777@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-761543777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hash mismatch in fixed-output derivation '/nix/store/qshi58p6j3xy776bzgihms5ngjkmlh2d-source':
  wanted: sha256:1l2c63vskp8kiyxiyi5rpgbmnv67ysn3y4lybd6nj0li5llibifi
  got:    sha256:0sjbqmz6qcvnz0hv87xha80qbhvmmyd675wyc5z4rgr34j2l1ymd
cannot build derivation '/nix/store/a3g6yvxg7fvyyi810jm4ldyzs7qg972b-coq-8.13.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9q6pnhkpp7zyyrf4rn49maczxcqapbk3-env.drv': 1 dependencies couldn't be built
```
