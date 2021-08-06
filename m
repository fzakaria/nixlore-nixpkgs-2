From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: 0.139.9 -> 0.140.0
Date: Fri, 06 Aug 2021 14:26:36 +0000
Message-ID: <131202.c894299062@nixpkgs.nixlore.dev>
In-Reply-To: <131202@nixpkgs.nixlore.dev>
References: <131202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131202#issuecomment-894299062
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is a wrong sha getting error in unstable

error: hash mismatch in fixed-output derivation '/nix/store/6hdddvsai8fsn34b9ksr6f10wdywhp96-source.drv':
         specified: sha256-Y1BlvUudxEZ1G893dwYU+R6k2QAYohx4+0yysYaUM0E=
            got:    sha256-D9CyJE6/latz4541NfOtvKy+kui3CVmD483SkdEJzyU=
error: 1 dependencies of derivation '/nix/store/lv6kdm46xmiq4syf3j90j0ghh8dckc7c-helmfile-0.140.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/947l34kqx5sgh4689h646a758k80sqhb-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vymf9ahzxfif90xk8vzz89n63x4kj1lf-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2kf5hj2kxhmmjxqkqvp2h3nkgfyj33x4-nixos-system-p53-nixos-21.05.2075.ff1ea3a36c1.drv' failed to build
