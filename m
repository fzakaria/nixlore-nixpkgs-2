From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/servers: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 20:16:49 +0000
Message-ID: <138526.c922530262@nixpkgs.nixlore.dev>
In-Reply-To: <138526@nixpkgs.nixlore.dev>
References: <138526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138526#issuecomment-922530262
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64

```
builder for '/nix/store/j7ixx9ll3r59cxs0v7mbhqjhv6xc3bl2-mod_fastcgi-2.4.7.1.drv' failed with exit code 1; last 10 log lines:
  unpacking source archive /nix/store/p4ag3062fia843q6sla2rmbpy0n2nbzl-source
  source root is source
  patching sources
  applying patch /nix/store/pw15rd1k2jjh08sy4945xvh3mzwniljd-compile-against-apache24.diff
  patching file fcgi.h
  Hunk #2 FAILED at 61.
  Hunk #3 FAILED at 369.
  2 out of 3 hunks FAILED -- saving rejects to file fcgi.h.rej
  patching file mod_fastcgi.c
  Hunk #2 succeeded at 3017 (offset -1 lines).
```
