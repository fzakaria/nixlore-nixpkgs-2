From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_auth_mellon: 0.13.1 -> 0.17.0
Date: Sat, 06 Mar 2021 00:53:12 +0000
Message-ID: <115135.rc588802554@nixpkgs.nixlore.dev>
In-Reply-To: <115135.rc587796767@nixpkgs.nixlore.dev>
References: <115135@nixpkgs.nixlore.dev> <115135.rc587796767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115135#discussion_r588802554
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_auth_mellon/fixdeps.patch b/pkgs/servers/http/apache-modules/mod_auth_mellon/fixdeps.patch
> @@ -1,8 +1,23 @@
> +diff --git a/Makefile.in b/Makefile.in

@jtojnar I'll make a PR upstream and hope they understand the black magic enough to merge it 😄 

Thanks for **always** holding the highest of standards.
