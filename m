From: "simon-andrews" <simon-andrews@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Thu, 19 Oct 2023 17:38:05 +0000
Message-ID: <236151.c1771435599@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-1771435599
X-GitHub-Login: simon-andrews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing this same issue on macOS.

```
$ cdk --version
2.99.1 (build b2a895e)
```
```
$ nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
