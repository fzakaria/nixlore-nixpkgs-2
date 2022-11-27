From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sun, 27 Nov 2022 12:52:46 +0000
Message-ID: <201997.c1328240527@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328240527
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
error: hash mismatch in fixed-output derivation '/nix/store/qwilqrbqf1lyj8dgdb5kzvcc3f1dzk2d-tensorflow-2.10.1-deps.tar.gz.drv':
         specified: sha256-j2k9Q+k41444nP1VjjkkNjXRov1uAda4RCMDMAthjr0=
            got:    sha256-/qPUDgfKsWCZh/pgZM4wm9+4U9U5kxxv7q3Uh7zKSO4=
```
