From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-mod: 2.10.0 -> 3.2.0
Date: Thu, 29 Oct 2020 13:26:35 +0000
Message-ID: <102027.c718751068@nixpkgs.nixlore.dev>
In-Reply-To: <102027@nixpkgs.nixlore.dev>
References: <102027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102027#issuecomment-718751068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102027` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gtypist
- xcowsay

  2 packages built:

- ding
- fortune

Unrelated to this PR
```
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/xilg2k9kqas8flrff9nfn5cdpcz19wkl-xcowsay-1.5 --enable-dbus
/nix/store/q1zjp9grl4w92qalkdqjs2bj5d0pf8ih-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
```
