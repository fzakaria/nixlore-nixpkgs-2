From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Wed, 20 Apr 2022 17:38:45 +0000
Message-ID: <129176.rc854393988@nixpkgs.nixlore.dev>
In-Reply-To: <129176@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r854393988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/add-HEAD-to-git-shortlog.patch b/pkgs/tools/misc/beam-book/add-HEAD-to-git-shortlog.patch
> @@ -0,0 +1,7 @@
> +--- a/bin/gitlog.sh	1969-12-31 18:00:01.000000000 -0600
> ++++ b/bin/gitlog.sh.fix	2021-07-03 12:07:09.851636280 -0500
> +@@ -1,3 +1,3 @@
> + #!/nix/store/ca5hi4m78vhqarchh9p71pl98lbpbh2f-bash-interactive-4.4-p23/bin/bash

That will most likely change in the next staging run.
