From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 13:54:11 +0000
Message-ID: <137838.rc709211911@nixpkgs.nixlore.dev>
In-Reply-To: <137838.rc709208950@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.rc709208950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r709211911
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    jsonschema
> +    testtools
> +    paramiko
> +    netaddr
> +    oslo-concurrency
> +    oslo-config
> +    oslo-log
> +    stestr

I should have noticed it. Sorry about that too.
