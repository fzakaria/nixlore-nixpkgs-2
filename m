From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 16 Mar 2022 11:11:47 +0000
Message-ID: <164372.rc827890245@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc827788085@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc827788085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r827890245
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7235,6 +7235,17 @@
>      githubId = 1267527;
>      name = "Daniel Firth";
>    };
> +  lockejan = {

Makes sense. I someone guessed it is preferred to put it into one commit. At least I found a PR which hasn't had a distinct commit for that but I'm all for atomic commits. I probably just found a bad example.
