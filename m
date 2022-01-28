From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaverwps: enable parallel build
Date: Fri, 28 Jan 2022 14:28:26 +0000
Message-ID: <156976.rc794551703@nixpkgs.nixlore.dev>
In-Reply-To: <156976.rc794549685@nixpkgs.nixlore.dev>
References: <156976@nixpkgs.nixlore.dev> <156976.rc794549685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156976#discussion_r794551703
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/reaver-wps/parallel-build.patch b/pkgs/tools/networking/reaver-wps/parallel-build.patch
> @@ -0,0 +1,11 @@
> +--- a/src/Makefile.in	2012-01-18 10:02:40.000000000 +0100

True, I lost that change when switching branches in git. Good you noticed. I'll change it right away.
