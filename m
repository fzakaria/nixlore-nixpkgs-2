From: "alex-wellbelove" <alex-wellbelove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.6 broken on aarch64-darwin
Date: Tue, 11 Oct 2022 17:55:22 +0000
Message-ID: <195086.c1275068161@nixpkgs.nixlore.dev>
In-Reply-To: <195086@nixpkgs.nixlore.dev>
References: <195086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195086#issuecomment-1275068161
X-GitHub-Login: alex-wellbelove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'm getting the same error on nix=2.11.0.

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels ... : `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
