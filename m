From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockfish: darwin build support
Date: Fri, 12 Feb 2021 23:31:11 +0000
Message-ID: <112943.rc575573641@nixpkgs.nixlore.dev>
In-Reply-To: <112943.patch.d1b8249e55a7@nixpkgs.nixlore.dev>
References: <112943@nixpkgs.nixlore.dev> <112943.patch.d1b8249e55a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112943#discussion_r575573641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9433,6 +9433,12 @@
>        fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B";
>      }];
>    };
> +  tmountain = {

This should have been in a separate commit.
