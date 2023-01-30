From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 30 Jan 2023 09:55:41 +0000
Message-ID: <210685.rc1090399301@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1089816539@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1089816539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1090399301
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/README.md b/pkgs/development/julia-modules/README.md
> @@ -0,0 +1,2 @@
> +The definitions in `default.nix` are generated with `julia2nix`. Use

I'll add a link to the file.
