From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.69.0.77 -> 8.75.0.140
Date: Mon, 30 Aug 2021 13:19:38 +0000
Message-ID: <135980.c908336991@nixpkgs.nixlore.dev>
In-Reply-To: <135980@nixpkgs.nixlore.dev>
References: <135980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135980#issuecomment-908336991
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the following error while building this pull request with `nixpkgs-review`:
```
/nix/store/y6pf36raff5cz0cmg4php9xgqb1n4j80-skypeforlinux-8.75.0.140/bin/skypeforlinux: error while loading shared libraries: libxshmfence.so.1: cannot open shared object file: No such file or directory
```
