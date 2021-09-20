From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] py-slvs: Init at 1.0.1
Date: Mon, 20 Sep 2021 12:17:06 +0000
Message-ID: <138630.rc712111673@nixpkgs.nixlore.dev>
In-Reply-To: <138630.patch.07dd8daf3e32@nixpkgs.nixlore.dev>
References: <138630@nixpkgs.nixlore.dev> <138630.patch.07dd8daf3e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138630#discussion_r712111673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5518,6 +5518,16 @@
>      githubId = 2396926;
>      name = "Justin Woo";
>    };
> +  jvanbruegge = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
