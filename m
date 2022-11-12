From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Sat, 12 Nov 2022 21:55:27 +0000
Message-ID: <199231.rc1020810677@nixpkgs.nixlore.dev>
In-Reply-To: <199231.patch.743f87f165e8@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.patch.743f87f165e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1020810677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4915,6 +4915,13 @@
>      githubId = 37017396;
>      name = "gbtb";
>    };
> +  gdamjan = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
