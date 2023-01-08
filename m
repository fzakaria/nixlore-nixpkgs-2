From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Sun, 08 Jan 2023 18:35:59 +0000
Message-ID: <209725.rc1064185027@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.8466afda05e2@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.8466afda05e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064185027
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13455,6 +13455,12 @@
>      githubId = 48666;
>      name = "Matthew \"strager\" Glazar";
>    };
> +  strangeglyph = {

Split this in a separate commit.
