From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scalapack: add darwin support
Date: Fri, 12 Aug 2022 07:40:45 +0000
Message-ID: <186209.rc944195894@nixpkgs.nixlore.dev>
In-Reply-To: <186209.patch.6ea4ce118423@nixpkgs.nixlore.dev>
References: <186209@nixpkgs.nixlore.dev> <186209.patch.6ea4ce118423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186209#discussion_r944195894
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4785,6 +4785,12 @@
>      githubId = 1447245;
>      name = "Robin Gloster";
>    };
> +  gnd = {

Please consider using your Github username as a maintainer tag. IMHO this makes it easier to communicate on GitHub.
