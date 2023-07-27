From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 16.1.3 -> 16.3.0
Date: Thu, 27 Jul 2023 12:59:20 +0000
Message-ID: <245517.rc1276246742@nixpkgs.nixlore.dev>
In-Reply-To: <245517.rc1274845089@nixpkgs.nixlore.dev>
References: <245517@nixpkgs.nixlore.dev> <245517.rc1274845089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245517#discussion_r1276246742
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-elasticsearch-indexer/default.nix b/pkgs/applications/version-management/gitlab/gitlab-elasticsearch-indexer/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildGoModule rec {
>    pname = "gitlab-elasticsearch-indexer";
> -  version = "4.3.5";
> +  version = "4.3.6";

can you push to this branch? if so, feel free to ad that change.
