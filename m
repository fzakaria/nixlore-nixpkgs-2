From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Thu, 19 May 2022 17:58:21 +0000
Message-ID: <173452.rc877370709@nixpkgs.nixlore.dev>
In-Reply-To: <173452.patch.0736effd973f@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev> <173452.patch.0736effd973f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#discussion_r877370709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10024,6 +10024,12 @@
>      githubId = 13000278;
>      name = "Maksim Bronsky";
>    };
> +  PlumpMath = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
