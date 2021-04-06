From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Tue, 06 Apr 2021 14:23:41 +0000
Message-ID: <118660.rc607896691@nixpkgs.nixlore.dev>
In-Reply-To: <118660.patch.d9e725e71721@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.patch.d9e725e71721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r607896691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10604,6 +10604,12 @@
>      githubId = 11824817;
>      name = "Marti Serra";
>    };
> +  xworld21 = {

Please put this into a separate commit with the message ``maintainers: add xworld21`` and sort it alphabetically.
