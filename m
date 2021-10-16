From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buf: 0.54.1 -> 1.0.0-rc7
Date: Sat, 16 Oct 2021 18:38:16 +0000
Message-ID: <141594.rc730297930@nixpkgs.nixlore.dev>
In-Reply-To: <141594.patch.82de845f3771@nixpkgs.nixlore.dev>
References: <141594@nixpkgs.nixlore.dev> <141594.patch.82de845f3771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141594#discussion_r730297930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6639,6 +6639,12 @@
>      githubId = 10626;
>      name = "Andreas Wagner";
>    };
> +  lrewega = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
