From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngloss: init at unstable-2020-11-25
Date: Wed, 29 Jun 2022 23:48:36 +0000
Message-ID: <179345.rc910494675@nixpkgs.nixlore.dev>
In-Reply-To: <179345.patch.64eb5ec86305@nixpkgs.nixlore.dev>
References: <179345@nixpkgs.nixlore.dev> <179345.patch.64eb5ec86305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179345#discussion_r910494675
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -97,6 +97,12 @@
>      github = "1000teslas";
>      githubId = 47207223;
>    };
> +  _2gn = {

This file should be in a separate commit, with the title

`maintainers: add myself`
