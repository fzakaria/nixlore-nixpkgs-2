From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: 0.139.9 -> 0.140.0
Date: Sat, 07 Aug 2021 19:46:09 +0000
Message-ID: <131202.c894699371@nixpkgs.nixlore.dev>
In-Reply-To: <131202@nixpkgs.nixlore.dev>
References: <131202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131202#issuecomment-894699371
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same
```
unpacking source archive /build/v0.140.0.tar.gz
hash mismatch in fixed-output derivation '/nix/store/x13j6xlxxya3qwwzn6ryvjsw15xa74y5-source':
  wanted: sha256:0h9kjj3b3cjczdw1r8hq03cs87pr2h37fxyg3dsldi4x9fynal33
  got:    sha256:09fg178r3lndwf1mj2dpx29bxb5wmprkadcywdrsp5dz9qjb5l0g
cannot build derivation '/nix/store/lv6kdm46xmiq4syf3j90j0ghh8dckc7c-helmfile-0.140.0.drv': 1 dependencies couldn't be built
```
