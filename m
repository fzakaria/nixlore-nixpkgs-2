From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtc: init at 0.2.12
Date: Fri, 05 Feb 2021 19:50:33 +0000
Message-ID: <112070.rc571212204@nixpkgs.nixlore.dev>
In-Reply-To: <112070.patch.a7e93d5273e8@nixpkgs.nixlore.dev>
References: <112070@nixpkgs.nixlore.dev> <112070.patch.a7e93d5273e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112070#discussion_r571212204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3065,6 +3065,12 @@
>      githubId = 8182846;
>      name = "Francesco Gazzetta";
>    };
> +  figsoda = {

Please put this into a separate commit with the message ``maintainers: add figsoda``.
