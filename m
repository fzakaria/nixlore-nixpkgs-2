From: "Bondrake" <Bondrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-python from unstable cannot be built due to too new lttng-ust
Date: Thu, 30 Sep 2021 08:24:58 +0000
Message-ID: <137314.c931021440@nixpkgs.nixlore.dev>
In-Reply-To: <137314@nixpkgs.nixlore.dev>
References: <137314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137314#issuecomment-931021440
X-GitHub-Login: Bondrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I'm getting this one too.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.7, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `"nixos-21.11pre319271.31ffc50c571"`
 - channels(bndr): `"home-manager, nixos-21.11pre319271.31ffc50c571"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
