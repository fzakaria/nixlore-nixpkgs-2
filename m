From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sat, 21 Nov 2020 22:22:17 +0000
Message-ID: <104530.rc528249848@nixpkgs.nixlore.dev>
In-Reply-To: <104530.patch.08dc17a30be7@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.patch.08dc17a30be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528249848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2371,6 +2371,16 @@
> [...]
> +  dwoffinden = {
> +    email = "daw@hey.com";
> +    github = "dwoffinden";
> +    githubId = 1432131;
> +    name = "Daniel Woffinden";
> +    keys = [{
> +      longkeyid = "rsa4096/0xF3EA503B360FBD40";
> +      fingerprint = "46FC 889E BC38 100E 51E8  3245 F3EA 503B 360F BD40";

Please follow the contributions guide and put this into a separate commit.
