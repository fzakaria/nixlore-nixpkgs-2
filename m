From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Wed, 11 May 2022 21:13:02 +0000
Message-ID: <129176.c1124300395@nixpkgs.nixlore.dev>
In-Reply-To: <129176@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#issuecomment-1124300395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` 
patching file Makefile
patching script interpreter paths in ./bin/gitlog.sh
./bin/gitlog.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash"
building
build flags: SHELL=/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash
./bin/gitlog.sh chapters/contributors.txt
make: *** [Makefile:6: chapters/contributors.txt] Error 1
builder for '/nix/store/592xm013ssxj2pnf6cavhr2a7qb5zi3f-the-beam-book-0.0.15.drv' failed with exit code 2
error: build of '/nix/store/592xm013ssxj2pnf6cavhr2a7qb5zi3f-the-beam-book-0.0.15.drv' failed
```
