From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altgraph: init at 0.17.3
Date: Mon, 10 Jul 2023 08:37:08 +0000
Message-ID: <224856.rc1257914091@nixpkgs.nixlore.dev>
In-Reply-To: <224856.rc1160144248@nixpkgs.nixlore.dev>
References: <224856@nixpkgs.nixlore.dev> <224856.rc1160144248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224856#discussion_r1257914091
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "A fork of graphlib: a graph (network) package for constructing graphs";
> +    longDescription = ''
> +      altgraph is a fork of graphlib: a graph (network) package for constructing graphs,
> +      BFS and DFS traversals, topological sort, shortest paths, etc. with graphviz output.
> +      altgraph includes some additional usage of Python 2.6+ features and enhancements related to modulegraph and macholib.
> +    '';
> +    homepage = "https://altgraph.readthedocs.io/";
> +    downloadPage = "https://pypi.org/project/altgraph/";

I thinks it's fine this way.
