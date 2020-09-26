From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Sat, 26 Sep 2020 13:16:13 +0000
Message-ID: <91674.c699494497@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699494497
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sorixelle I get:

```
thomas@argo /nix/store/0m3nr7s3yac9zm9nm4darm7ifwg72217-zynaddsubfx-3.0.5/lib/vst
 % file *.so
ZynAddSubFX.so:      ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
ZynAlienWah.so:      ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
ZynChorus.so:        ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
ZynDistortion.so:    ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
ZynDynamicFilter.so: ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
ZynEcho.so:          ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
ZynPhaser.so:        ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
ZynReverb.so:        ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), statically linked, not stripped
```
