From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juju: init at 2.8.7
Date: Mon, 05 Jul 2021 15:27:15 +0000
Message-ID: <129279.rc664010172@nixpkgs.nixlore.dev>
In-Reply-To: <129279.patch.b3f09a606465@nixpkgs.nixlore.dev>
References: <129279@nixpkgs.nixlore.dev> <129279.patch.b3f09a606465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129279#discussion_r664010172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1915,6 +1915,16 @@
>      githubId = 3956062;
>      name = "Simon Lackerbauer";
>    };
> +  citadelcore = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
