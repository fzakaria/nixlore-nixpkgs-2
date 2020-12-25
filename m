From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkb-switch-i3: init at 1.8.1
Date: Fri, 25 Dec 2020 16:45:51 +0000
Message-ID: <107579.rc548891786@nixpkgs.nixlore.dev>
In-Reply-To: <107579.patch.26d6d0fcfb77@nixpkgs.nixlore.dev>
References: <107579@nixpkgs.nixlore.dev> <107579.patch.26d6d0fcfb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107579#discussion_r548891786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2863,6 +2863,12 @@
>      githubId = 30512529;
>      name = "Evils";
>    };
> +  ewok = {

Please put this into a separate commit with the message ``maintainers: add ewok``.
