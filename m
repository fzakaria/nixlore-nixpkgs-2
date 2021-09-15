From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 13:32:04 +0000
Message-ID: <137838.rc709190276@nixpkgs.nixlore.dev>
In-Reply-To: <137838.rc709153272@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.rc709153272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r709190276
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-manilaclient/default.nix b/pkgs/development/python-modules/python-manilaclient/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    simplejson
> +    Babel
> +    osc-lib
> +    python-keystoneclient
> +    debtcollector
> +  ];
> +
> +  doCheck = false;

Done
