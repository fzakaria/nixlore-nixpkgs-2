From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneko: 1.2.sakura.5 -> 1.2.hanami.6, and change upstream
Date: Mon, 31 May 2021 10:07:27 +0000
Message-ID: <124579.rc642376035@nixpkgs.nixlore.dev>
In-Reply-To: <124579.patch.b4778d1cac92@nixpkgs.nixlore.dev>
References: <124579@nixpkgs.nixlore.dev> <124579.patch.b4778d1cac92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124579#discussion_r642376035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4323,6 +4323,16 @@
>      githubId = 54999;
>      name = "Ariel Nunez";
>    };
> +  irenes = {

Please put this into a separate commit with the message ``maintainers: add irenes`` and sort it alphabetically.
