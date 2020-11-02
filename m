From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Mon, 02 Nov 2020 11:34:38 +0000
Message-ID: <102306.c720417556@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-720417556
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also
```
builder for '/nix/store/84acgp778yyynrsaphic1bwvmv3bav6k-apk-tools-2.10.5.drv' failed with exit code 2; last 10 log lines:
  make[1]: *** [Make.rules:202: libfetch/fetch.o] Error 127
  /nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: gcc: command not found
  /nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: gcc: command not found
  /nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: gcc: command not found
  /nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: gcc: command not found
  make[1]: *** [Make.rules:202: libfetch/file.o] Error 127
  make[1]: *** [Make.rules:202: libfetch/http.o] Error 127
  make[1]: *** [Make.rules:202: libfetch/openssl-compat.o] Error 127
  make[1]: *** [Make.rules:202: libfetch/ftp.o] Error 127
  make: *** [Make.rules:288: libfetch/] Error 2
```
