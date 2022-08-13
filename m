From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: 1.17 -> 1.20
Date: Sat, 13 Aug 2022 23:38:55 +0000
Message-ID: <184813.c1214246960@nixpkgs.nixlore.dev>
In-Reply-To: <184813@nixpkgs.nixlore.dev>
References: <184813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184813#issuecomment-1214246960
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg failed with

```
error: hash mismatch in fixed-output derivation '/nix/store/m8w9wx557kkv655sc7nzkhcr0vh01vrx-squeekboard-1.19.0-vendor.tar.gz.drv':
         specified: sha256-zK1O8GYVCtxqPpFBmEMYPCo8LgtY9JAGFMctVdAw+Sk=
            got:    sha256-m1EiqzjG57fExmIlMY1qFS47c5qbb+TlnTIRXNL/hiY=
error: 1 dependencies of derivation '/nix/store/34qag0b6fgxvpsviylxxywyqhv1l0l3j-squeekboard-1.19.0.drv' failed to build
```
