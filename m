From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluetooth_battery: init at 1.2.0
Date: Mon, 18 Jan 2021 17:32:29 +0000
Message-ID: <103023.rc559716342@nixpkgs.nixlore.dev>
In-Reply-To: <103023.patch.f4e5080f07f2@nixpkgs.nixlore.dev>
References: <103023@nixpkgs.nixlore.dev> <103023.patch.f4e5080f07f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103023#discussion_r559716342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1483,6 +1483,12 @@
>      githubId = 33503784;
>      name = "Yucheng Zhang";
>    };
> +  cheriimoya = {

Please put this into a separate commit with the message ``maintainers: add cheriimoya``.
