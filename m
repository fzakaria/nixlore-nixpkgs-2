From: "iamdenchik" <iamdenchik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] IPMIView: 2.17.0 -> 2.18.0
Date: Wed, 09 Dec 2020 10:10:37 +0000
Message-ID: <106428.c741671657@nixpkgs.nixlore.dev>
In-Reply-To: <106428@nixpkgs.nixlore.dev>
References: <106428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106428#issuecomment-741671657
X-GitHub-Login: iamdenchik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's okay if you don't know how to fix the libIKVM patching issue by yourself, I can help you if you'd like.

help me, please)

```
Running desktop-file validation
building '/nix/store/xawpdj7id36y11vzqp2pid2f599wqawy-IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64.tar.gz.drv'...

trying https://www.supermicro.com/wftp/utility/IPMIView/Linux/IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  103M  100  103M    0     0  7699k      0  0:00:13  0:00:13 --:--:-- 7679k
copying path '/nix/store/a1hpnpjrxdllbfg179vzj7hnh581sz3c-gcc-wrapper-9.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qkgbmfnkxw51sfzrxlxsbj6kf2zi7ab2-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/vrc3a2bp9v4np94gjazwwr98bwxbw7lz-IPMIView-2.18.0.drv'...
unpacking sources
unpacking source archive /nix/store/4mx1wp32ijww8w33znjxnvrv33wr1kz9-IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64.tar.gz
source root is IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64
setting SOURCE_DATE_EPOCH to timestamp 1602065497 of file IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64/libiKVM_v11_64.so
patching sources
configuring
no configure script, doing nothing
building
patchelf: no section headers. The input file is probably a statically linked, self-decompressing binary
builder for '/nix/store/vrc3a2bp9v4np94gjazwwr98bwxbw7lz-IPMIView-2.18.0.drv' failed with exit code 1
error: build of '/nix/store/vrc3a2bp9v4np94gjazwwr98bwxbw7lz-IPMIView-2.18.0.drv' failed
```
