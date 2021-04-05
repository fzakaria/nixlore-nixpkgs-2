From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.2.2 -> 1.3.0
Date: Mon, 05 Apr 2021 19:29:40 +0000
Message-ID: <118419.c813598702@nixpkgs.nixlore.dev>
In-Reply-To: <118419@nixpkgs.nixlore.dev>
References: <118419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118419#issuecomment-813598702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

luxcorerender:
```
       > Package mount was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `mount.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'mount', required by 'gio-2.0', not found
       > Package mount was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `mount.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'mount', required by 'gio-2.0', not found
       > Package mount was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `mount.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'mount', required by 'gio-2.0', not found
       > Package mount was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `mount.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'mount', required by 'gio-2.0', not found
       > -- Found BISON: /nix/store/ybl3zad6ihv60d4w0nprcj5a9g94z1z3-bison-3.7.6/bin/bison (found version "3.7.6")
       > -- Found FLEX: /nix/store/qrq8px6m7v85j9jcp7zzk1pkawmrll43-flex-2.6.4/bin/flex (found version "2.6.4")
       > CMake Error at CMakeLists.txt:119 (MESSAGE):
       >   --> Could not locate required Intel Oidn files - Please check
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/qkfq09dc8jcpwa8jyrgs5m0zm1cxla4n-luxcorerender-2.4.drv'.
```
