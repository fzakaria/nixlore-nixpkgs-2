From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.aionotify: init at 0.2.0
Date: Tue, 29 Sep 2020 06:51:50 +0000
Message-ID: <98406.c700489470@nixpkgs.nixlore.dev>
In-Reply-To: <98406@nixpkgs.nixlore.dev>
References: <98406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98406#issuecomment-700489470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the template is there for a reason, running `nixpkgs-review` saves me from having to run it for you

```
cannot build derivation '/nix/store/73khy0q1jkh1vxw2vd2m3nnp1j2n5hy2-env.drv': 2 dependencies couldn't be built
[0 built (2 failed), 0.0 MiB DL]
error: build of '/nix/store/73khy0q1jkh1vxw2vd2m3nnp1j2n5hy2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/98406
2 packages failed to build:
python37Packages.aionotify python38Packages.aionotify
```
