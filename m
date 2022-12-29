From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylish: init at unstable-2022-12-05
Date: Thu, 29 Dec 2022 12:42:11 +0000
Message-ID: <208224.rc1058931134@nixpkgs.nixlore.dev>
In-Reply-To: <208224.patch.66a0e92362a6@nixpkgs.nixlore.dev>
References: <208224@nixpkgs.nixlore.dev> <208224.patch.66a0e92362a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208224#discussion_r1058931134
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13718,6 +13718,12 @@
>      githubId = 66133083;
>      name = "Tomas Bravo";
>    };
> +  tchab = {

The maintainers list deserves its own commit.

No need for a PR, just split this in a new commit with the title `maintainers: add tchab`.

Tutorial: https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits
