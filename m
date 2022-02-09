From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leetcode-cli: init at 0.3.10
Date: Wed, 09 Feb 2022 18:39:34 +0000
Message-ID: <158733.rc802978686@nixpkgs.nixlore.dev>
In-Reply-To: <158733.patch.6c4ac11f0ad4@nixpkgs.nixlore.dev>
References: <158733@nixpkgs.nixlore.dev> <158733.patch.6c4ac11f0ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158733#discussion_r802978686
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2382,6 +2382,13 @@
>      githubId = 11145016;
>      name = "J.C.";
>    };
> +  congee = {

Would you mind making a separate commit for adding yourself as a maintainer (before the `leetcode: init` commit, git history-wise), with the message resembling `maintainers: add congee`? Thanks!
