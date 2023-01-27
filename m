From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Can't find PDF files in "Open"
Date: Fri, 27 Jan 2023 07:34:37 +0000
Message-ID: <209706.c1406125162@nixpkgs.nixlore.dev>
In-Reply-To: <209706@nixpkgs.nixlore.dev>
References: <209706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209706#issuecomment-1406125162
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also unable to reproduce this on latest unstable in a KDE wayland session.
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05.20230127.782af6c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/etc/nixPath`
 ```
