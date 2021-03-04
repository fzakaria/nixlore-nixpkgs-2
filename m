From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_auth_mellon: 0.13.1 -> 0.17.0
Date: Thu, 04 Mar 2021 20:17:53 +0000
Message-ID: <115135.rc587796767@nixpkgs.nixlore.dev>
In-Reply-To: <115135.patch.90649bacfbc4@nixpkgs.nixlore.dev>
References: <115135@nixpkgs.nixlore.dev> <115135.patch.90649bacfbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115135#discussion_r587796767
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_auth_mellon/fixdeps.patch b/pkgs/servers/http/apache-modules/mod_auth_mellon/fixdeps.patch
> @@ -1,8 +1,23 @@
> +diff --git a/Makefile.in b/Makefile.in

Has there been any attempts to upstream this patch?
