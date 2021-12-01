From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Wed, 01 Dec 2021 14:37:08 +0000
Message-ID: <146994.rc760244524@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc754285620@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc754285620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r760244524
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6250,6 +6250,12 @@
>      githubId = 15692230;
>      name = "Muhammad Herdiansyah";
>    };
> +  koozz = {

I have split the maintainer and the python(lib+cli) into two commits.
