From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beancount-language-server: refactor -> 1.1.1
Date: Sun, 15 May 2022 11:19:54 +0000
Message-ID: <171766.rc873152887@nixpkgs.nixlore.dev>
In-Reply-To: <171766.patch.8143329fc8bf@nixpkgs.nixlore.dev>
References: <171766@nixpkgs.nixlore.dev> <171766.patch.8143329fc8bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171766#discussion_r873152887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10098,6 +10098,12 @@
>      githubId = 10473184;
>      name = "Jia Xiaodong";
>    };
> +  polarmutex = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
