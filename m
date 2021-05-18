From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: relax zeroconf dependency pin
Date: Tue, 18 May 2021 11:04:12 +0000
Message-ID: <123450.c843075047@nixpkgs.nixlore.dev>
In-Reply-To: <123450@nixpkgs.nixlore.dev>
References: <123450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123450#issuecomment-843075047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
copying path '/nix/store/4wiwg0szz8n1kwlyxzz72fg4hmaqsh2l-platformio-5.1.1' from 'ssh://amy.r'...
building '/nix/store/jvkv5x3m11n16plva8g7hikl8aykrd72-platformio-usr-target.drv'...
collision between `/nix/store/6v7c6dswpch7mfgf09hr840dd6y24qrw-glibc-multi-2.32-46/lib/locale/locale-archive' and `/nix/store/ylz1dd8ks4cfag4mwks5dqsfqs2lcyzq-glibc-locales-2.32-46/lib/locale/locale-archive'
collision between `/nix/store/v53wvjyvw7gyd99a6m07x3z79z8rh819-gcc-10.3.0-lib/lib64/libgcc_s.so' and `/nix/store/6v7c6dswpch7mfgf09hr840dd6y24qrw-glibc-multi-2.32-46/lib64/libgcc_s.so'
collision between `/nix/store/v53wvjyvw7gyd99a6m07x3z79z8rh819-gcc-10.3.0-lib/lib64/libgcc_s.so.1' and `/nix/store/6v7c6dswpch7mfgf09hr840dd6y24qrw-glibc-multi-2.32-46/lib64/libgcc_s.so.1'
collision between `/nix/store/v53wvjyvw7gyd99a6m07x3z79z8rh819-gcc-10.3.0-lib/lib/libgcc_s.so' and `/nix/store/6v7c6dswpch7mfgf09hr840dd6y24qrw-glibc-multi-2.32-46/lib/libgcc_s.so'
collision between `/nix/store/v53wvjyvw7gyd99a6m07x3z79z8rh819-gcc-10.3.0-lib/lib/libgcc_s.so.1' and `/nix/store/6v7c6dswpch7mfgf09hr840dd6y24qrw-glibc-multi-2.32-46/lib/libgcc_s.so.1'
Use of uninitialized value in string eq at /nix/store/8757vm9lmk40sadi3nfc1s2a1rdgjyly-builder.pl line 133.
collision between `/nix/store/dr43609v0y8n1q9xw9x9gkrgqpw1s0a7-shadow-4.8.1/etc/pam.d' and `/nix/store/7cpvgsl97lp9jsq5wsbqqclz28nl5d4p-platformio-chrootenv-etc/etc/pam.d'
Use of uninitialized value in string eq at /nix/store/8757vm9lmk40sadi3nfc1s2a1rdgjyly-builder.pl line 133.
collision between `/nix/store/dr43609v0y8n1q9xw9x9gkrgqpw1s0a7-shadow-4.8.1/etc/login.defs' and `/nix/store/7cpvgsl97lp9jsq5wsbqqclz28nl5d4p-platformio-chrootenv-etc/etc/login.defs'
created 1446 symlinks in user environment
```
