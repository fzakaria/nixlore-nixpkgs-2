From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Sat, 11 Jun 2022 06:18:19 +0000
Message-ID: <164248.c1152865749@nixpkgs.nixlore.dev>
In-Reply-To: <164248@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#issuecomment-1152865749
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
trying https://github.com/majn/telegram-purple/archive/v1.3.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  195k    0  195k    0     0   251k      0 --:--:-- --:--:-- --:--:--  251k
unpacking source archive /build/v1.3.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/qr08jnmzia944k7myr9b972zvyki52gv-source.drv':
         specified: sha256-14VzCMvzAEmye0N98r+P+ub5CeA9vu8c/xqefuWVI10=
            got:    sha256-0OvpC2n9FQfa55Mty7Vm9TzyhVqdq1yAae0vcW4cW+U=
```
cc @fpletz @orivej @jagajaga
