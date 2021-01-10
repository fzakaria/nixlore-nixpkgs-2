From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 09:33:33 +0000
Message-ID: <108923.rc554539462@nixpkgs.nixlore.dev>
In-Reply-To: <108923.patch.db0d9e851096@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.patch.db0d9e851096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554539462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6385,6 +6385,12 @@
>      githubId = 364510;
>      name = "Tobias Geerinckx-Rice";
>    };
> +  ndl = {

Please put this into a separate commit with the message ``maintainers: add ndl``.
