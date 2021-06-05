From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphinEmuMaster: 5.0-14002 -> 5.0-14345
Date: Sat, 05 Jun 2021 22:29:51 +0000
Message-ID: <125855.rc646043406@nixpkgs.nixlore.dev>
In-Reply-To: <125855.patch.b05b87b54ca0@nixpkgs.nixlore.dev>
References: <125855@nixpkgs.nixlore.dev> <125855.patch.b05b87b54ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125855#discussion_r646043406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -21,13 +21,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "dolphin-emu";
>      repo = "dolphin";
> -    rev = "53222560650e4a99eceafcd537d4e04d1c50b3a6";
> -    sha256 = "1m71gk9hm011fpv5hmpladf7abkylmawgr60d0czkr276pzg04ky";
> +    rev = "2f8c9a77356b8eac8fdff0e9312fe2a8896c92b5";
> +    sha256 = "0aw67drwsbswqcg18y1rx3di3hcq03pn7idk8s0mfi7sa8wja9i4";

```suggestion
    sha256 = "0kg85jd58086argvljz8blhqfhfj716hp9jlr1vr593xp2vni2xl";
```
