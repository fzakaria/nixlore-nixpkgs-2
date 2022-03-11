From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammactl: init at unstable-2021-09-13
Date: Fri, 11 Mar 2022 22:47:26 +0000
Message-ID: <163388.rc825174921@nixpkgs.nixlore.dev>
In-Reply-To: <163388.patch.aff47e64c62d@nixpkgs.nixlore.dev>
References: <163388@nixpkgs.nixlore.dev> <163388.patch.aff47e64c62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163388#discussion_r825174921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7217,6 +7217,12 @@
>      githubId = 1267527;
>      name = "Daniel Firth";
>    };
> +  lodi = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
