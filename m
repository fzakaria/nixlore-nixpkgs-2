From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Thu, 17 Jun 2021 01:22:21 +0000
Message-ID: <102512.rc653158720@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc653108909@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc653108909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r653158720
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4097,6 +4097,12 @@
>      githubId = 131599;
>      name = "Martin Weinelt";
>    };
> +  hexchen = {

alphabetic sorting seems to have broken during rebasing at some point, fixed it now.
