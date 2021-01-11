From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 19:49:22 +0000
Message-ID: <108947.rc555297713@nixpkgs.nixlore.dev>
In-Reply-To: <108947.r565664806@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.r565664806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555297713
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4666,6 +4666,12 @@
>      githubId = 494012;
>      name = "Kevin Cox";
>    };
> +  kevingriffin = {

Please split this into a separate commit: `maintainers: add kevingriffin`.

EDIT: didn't realize this was part of the `babelfish` PR -- do this there, then, please.
