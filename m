From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humility: init at unstable-2022-09-15
Date: Sun, 25 Sep 2022 01:57:03 +0000
Message-ID: <192842.rc979341253@nixpkgs.nixlore.dev>
In-Reply-To: <192842.patch.acf5b5d79d8c@nixpkgs.nixlore.dev>
References: <192842@nixpkgs.nixlore.dev> <192842.patch.acf5b5d79d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192842#discussion_r979341253
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13276,6 +13276,12 @@
>      githubId = 57180880;
>      name = "Ansh Tyagi";
>    };
> +  therishidesai = {

Add yourself as a maintainer in a separate commit - no necessity of a separate _pull request_.

Follow the tutorial:

https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits
