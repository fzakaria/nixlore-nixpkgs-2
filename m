From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 15:04:49 +0000
Message-ID: <220486.rc1246751902@nixpkgs.nixlore.dev>
In-Reply-To: <220486.patch.867cca0ef46e@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.patch.867cca0ef46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246751902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6512,6 +6512,11 @@
>      githubId = 1817528;
>      name = "Igor Polyakov";
>    };
> +  iquerejeta = {

Please put this hunk into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
