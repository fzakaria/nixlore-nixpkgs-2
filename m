From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of extra-utils (in stage-1) fails
Date: Thu, 01 Dec 2022 16:40:46 +0000
Message-ID: <203780.c1334046652@nixpkgs.nixlore.dev>
In-Reply-To: <203780@nixpkgs.nixlore.dev>
References: <203780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203780#issuecomment-1334046652
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, here's information about my last _successful_ NixOS build:

```
❯ nixos-version
22.11pre423448.a2a777538d9 (Raccoon)

❯  sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
  67   2022-11-05 18:12:59   (current)
```
