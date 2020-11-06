From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Fri, 06 Nov 2020 16:18:15 +0000
Message-ID: <102594.c723167146@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-723167146
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command to build a system with this PR is:

```sh
sudo nixos-rebuild switch -I nixpkgs=https://github.com/doronbehar/nixpkgs/archive/f54a8fb491a3f7914d24e1f605218f8081de7bfb.tar.gz
```
