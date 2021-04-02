From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Fri, 02 Apr 2021 16:17:25 +0000
Message-ID: <116067.rc606308104@nixpkgs.nixlore.dev>
In-Reply-To: <116067.patch.5156911479d9@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.patch.5156911479d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r606308104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2375,6 +2375,12 @@
>      githubId = 10913120;
>      name = "Dje4321";
>    };
> +  djwf = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
