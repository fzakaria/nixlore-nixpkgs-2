From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] disfetch: init at 1.12
Date: Mon, 28 Dec 2020 15:14:56 +0000
Message-ID: <107788.rc549382780@nixpkgs.nixlore.dev>
In-Reply-To: <107788.r559185281@nixpkgs.nixlore.dev>
References: <107788@nixpkgs.nixlore.dev> <107788.r559185281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107788#discussion_r549382780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9275,6 +9275,12 @@
>      githubId = 2212422;
>      name = "uwap";
>    };
> +  v = {

Please put this into a separate commit with the message ``maintainers: add veleth`` and maybe change your name to veleth.
