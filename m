From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxi-tools: init at 1.21
Date: Thu, 23 Jun 2022 00:04:22 +0000
Message-ID: <107227.rc904408126@nixpkgs.nixlore.dev>
In-Reply-To: <107227.patch.03a317d9625a@nixpkgs.nixlore.dev>
References: <107227@nixpkgs.nixlore.dev> <107227.patch.03a317d9625a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107227#discussion_r904408126
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9660,6 +9660,10 @@
>      email = "oliver.huntuk@gmail.com";
>      name = "Oliver Hunt";
>    };
> +  vq = {
> +    email = "vq@erq.se";
> +    name = "Daniel Nilsson";

this isn't actually a correct entry to maintainers-list, because it misses the github handle and id, but :ok:
