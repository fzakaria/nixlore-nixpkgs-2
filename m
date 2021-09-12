From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains-ng: init at 4.15
Date: Sun, 12 Sep 2021 22:29:21 +0000
Message-ID: <137541.rc706921825@nixpkgs.nixlore.dev>
In-Reply-To: <137541.patch.e10f7e4cc1f4@nixpkgs.nixlore.dev>
References: <137541@nixpkgs.nixlore.dev> <137541.patch.e10f7e4cc1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137541#discussion_r706921825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12492,4 +12492,14 @@
>      github = "rski";
>      githubId = 2960312;
>    };
> +  zenithal = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
