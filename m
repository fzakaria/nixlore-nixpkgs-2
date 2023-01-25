From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gallia: 1.0.3 -> 1.1.4
Date: Wed, 25 Jan 2023 16:58:02 +0000
Message-ID: <206209.rc1086907879@nixpkgs.nixlore.dev>
In-Reply-To: <206209.patch.750cfd8f857f@nixpkgs.nixlore.dev>
References: <206209@nixpkgs.nixlore.dev> <206209.patch.750cfd8f857f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206209#discussion_r1086907879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16420,4 +16420,10 @@
>      github = "srounce";
>      githubId = 60792;
>    };
> +  rumpelsepp = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
