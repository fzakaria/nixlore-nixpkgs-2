From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2020-08-30
Date: Thu, 03 Sep 2020 21:42:33 +0000
Message-ID: <96940.rc483269776@nixpkgs.nixlore.dev>
In-Reply-To: <96940.rc482509251@nixpkgs.nixlore.dev>
References: <96940@nixpkgs.nixlore.dev> <96940.rc482509251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96940#discussion_r483269776
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "Bios-Marcel";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-CwOI7Ah4+sxD9We+Va5a6jYat5mjOeBk2EsOfwskz6k=";
> +  };
> +
> +  subPackages = [ "." ];
> +

I take that back then, must have been getting it mixed up with something else.
