From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxc-container: undo some of the minimal profile stuff
Date: Fri, 09 Dec 2022 19:36:31 +0000
Message-ID: <205346.rc1044786534@nixpkgs.nixlore.dev>
In-Reply-To: <205346.patch.4165ff32cfe7@nixpkgs.nixlore.dev>
References: <205346@nixpkgs.nixlore.dev> <205346.patch.4165ff32cfe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205346#discussion_r1044786534
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -64,6 +64,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The minimal ISO image now use `nixos/modules/profiles/minimal.nix` profile.

```suggestion
- The minimal ISO image now uses the `nixos/modules/profiles/minimal.nix` profile.

```
