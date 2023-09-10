From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iruby: 0.3 -> 0.7.4, fix build, and add update script
Date: Sun, 10 Sep 2023 03:03:27 +0000
Message-ID: <252278.rc1320681173@nixpkgs.nixlore.dev>
In-Reply-To: <252278.rc1320561521@nixpkgs.nixlore.dev>
References: <252278@nixpkgs.nixlore.dev> <252278.rc1320561521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252278#discussion_r1320681173
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/update.sh b/pkgs/applications/editors/jupyter-kernels/iruby/update.sh
> @@ -0,0 +1,9 @@
> +#!/usr/bin/env sh
> +
> +# First, manually update Gemfile

Okay, just did this in the latest commit!
