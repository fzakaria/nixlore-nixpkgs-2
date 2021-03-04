From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_auth_mellon: 0.13.1 -> 0.17.0
Date: Thu, 04 Mar 2021 20:20:00 +0000
Message-ID: <115135.rc587798013@nixpkgs.nixlore.dev>
In-Reply-To: <115135.rc587796767@nixpkgs.nixlore.dev>
References: <115135@nixpkgs.nixlore.dev> <115135.rc587796767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115135#discussion_r587798013
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_auth_mellon/fixdeps.patch b/pkgs/servers/http/apache-modules/mod_auth_mellon/fixdeps.patch
> @@ -1,8 +1,23 @@
> +diff --git a/Makefile.in b/Makefile.in

Not that I'm aware of. Since `.ac` files are black magic to me I'm probably not in a position to do so either.
