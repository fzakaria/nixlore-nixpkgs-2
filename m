From: "kf5grd" <kf5grd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 16:24:35 +0000
Message-ID: <111405.rc567449449@nixpkgs.nixlore.dev>
In-Reply-To: <111405.rc567385904@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.rc567385904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567449449
X-GitHub-Login: kf5grd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8417,6 +8417,12 @@
>      githubId = 997855;
>      name = "Narazaki Shuji";
>    };
> +  shofius = {

Should that be a separate commit in the same PR, or should I make a new PR for that?
