From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef-statusnotifier-plugin: init at 1.6
Date: Fri, 23 Jul 2021 09:38:48 +0000
Message-ID: <130534.rc675433150@nixpkgs.nixlore.dev>
In-Reply-To: <130534.patch.b354b4fc4bd8@nixpkgs.nixlore.dev>
References: <130534@nixpkgs.nixlore.dev> <130534.patch.b354b4fc4bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130534#discussion_r675433150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5749,6 +5749,12 @@
>      githubId = 278013;
>      name = "Tomasz Kontusz";
>    };
> +  kurnevsky = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
