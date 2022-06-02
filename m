From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-primehack: 1.0.5 -> 1.0.6
Date: Thu, 02 Jun 2022 16:38:57 +0000
Message-ID: <175922.rc888167262@nixpkgs.nixlore.dev>
In-Reply-To: <175922.patch.6d4dfe7906d7@nixpkgs.nixlore.dev>
References: <175922@nixpkgs.nixlore.dev> <175922.patch.6d4dfe7906d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175922#discussion_r888167262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
> @@ -146,6 +146,6 @@ stdenv.mkDerivation rec {
>      # x86_32 is an unsupported platform.

```suggestion
```
i686 is barely supported.
