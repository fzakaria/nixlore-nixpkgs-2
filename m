From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 11:12:23 +0000
Message-ID: <174156.rc885508493@nixpkgs.nixlore.dev>
In-Reply-To: <174156.patch.4eeafebc3c5c@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.patch.4eeafebc3c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885508493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5937,6 +5937,12 @@
>      githubId = 1667473;
>      name = "Jethro Kuan";
>    };
> +  jevy = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
