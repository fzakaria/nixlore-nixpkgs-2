From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitch: init at 0.1.6
Date: Wed, 21 Sep 2022 04:48:50 +0000
Message-ID: <192145.rc976031289@nixpkgs.nixlore.dev>
In-Reply-To: <192145.patch.4679fd6e63b4@nixpkgs.nixlore.dev>
References: <192145@nixpkgs.nixlore.dev> <192145.patch.4679fd6e63b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192145#discussion_r976031289
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15401,4 +15401,10 @@
>      github = "zuzuleinen";
>      githubId = 944919;
>    };
> +  quasigod-io = {

Please split the PR into two commits - one for adding the maintainer, one for the package.
