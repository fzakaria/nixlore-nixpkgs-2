From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pulsar-client-cpp
Date: Tue, 30 Nov 2021 19:14:22 +0000
Message-ID: <146913.rc759585249@nixpkgs.nixlore.dev>
In-Reply-To: <146913.patch.845e53631829@nixpkgs.nixlore.dev>
References: <146913@nixpkgs.nixlore.dev> <146913.patch.845e53631829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146913#discussion_r759585249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4181,6 +4181,12 @@
>      githubId = 37017396;
>      name = "gbtb";
>    };
> +  gdifolco = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
