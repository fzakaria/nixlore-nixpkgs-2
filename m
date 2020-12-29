From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: 1.8.2 -> 1.10.0
Date: Tue, 29 Dec 2020 03:25:27 +0000
Message-ID: <97154.rc549554478@nixpkgs.nixlore.dev>
In-Reply-To: <97154.patch.976dd4bcaa4b@nixpkgs.nixlore.dev>
References: <97154@nixpkgs.nixlore.dev> <97154.patch.976dd4bcaa4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97154#discussion_r549554478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7090,6 +7090,12 @@
>      githubId = 4477729;
>      name = "Sergey Mironov";
>    };
> +  smunix = {

Please put this into a separate commit with the message ``maintainers: add smunix``.
