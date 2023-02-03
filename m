From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 22.3.3
Date: Fri, 03 Feb 2023 03:46:22 +0000
Message-ID: <213199.c1414826273@nixpkgs.nixlore.dev>
In-Reply-To: <213199@nixpkgs.nixlore.dev>
References: <213199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213199#issuecomment-1414826273
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got

```
error: hash mismatch in fixed-output derivation '/nix/store/zykycsgd8hblfcxfr2jvi273dm7b61zg-dbeaver-22.3.3-maven-deps.drv':
         specified: sha256-vS7lPTDfMiA0m0nR8B2x8t5Qag031jxxjfOeEXJ/SaE=
            got:    sha256-2x0xR29x7l5l/k3zk1Q5AxItHQVFtJ2C1bX41Cdf6N8=
error: 1 dependencies of derivation '/nix/store/q2wfac2ms2c4pf90n3ibc7dx4xaq9jld-dbeaver-22.3.3.drv' failed to build
```

on staging-next
