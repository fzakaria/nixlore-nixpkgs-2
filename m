From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 11:11:12 +0000
Message-ID: <220486.rc1246478540@nixpkgs.nixlore.dev>
In-Reply-To: <220486.patch.867cca0ef46e@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.patch.867cca0ef46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246478540
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6512,6 +6512,11 @@
>      githubId = 1817528;
>      name = "Igor Polyakov";
>    };
> +  iquerejeta = {
> +    name = "Inigo Querejeta-Azurmendi";

We also try to have attributes sorted alphabetically, but it's just a detail. If you modify this once again, please sort them.
