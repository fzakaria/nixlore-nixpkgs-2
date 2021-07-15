From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Thu, 15 Jul 2021 20:06:57 +0000
Message-ID: <130105.rc670771076@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.b8a905931ebf@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.b8a905931ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r670771076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6604,6 +6604,12 @@
>      githubId = 35892750;
>      name = "Maxine Aubrey";
>    };
> +  maxhille = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
