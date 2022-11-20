From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Sun, 20 Nov 2022 22:32:31 +0000
Message-ID: <166858.rc1027364972@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.4c3c1b7bfa92@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.4c3c1b7bfa92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r1027364972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15893,4 +15893,10 @@
>      github = "wuyoli";
>      githubId = 104238274;
>    };
> +  ifd3f = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
