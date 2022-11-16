From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexgui: init at unstable-2022-5-30
Date: Wed, 16 Nov 2022 19:57:32 +0000
Message-ID: <200737.rc1024449839@nixpkgs.nixlore.dev>
In-Reply-To: <200737.patch.3fd24c2ee8f9@nixpkgs.nixlore.dev>
References: <200737@nixpkgs.nixlore.dev> <200737.patch.3fd24c2ee8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200737#discussion_r1024449839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14236,6 +14236,12 @@
>      githubId = 32751441;
>      name = "urlordjames";
>    };
> +  ursi = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
