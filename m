From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Tue, 06 Apr 2021 20:17:33 +0000
Message-ID: <118685.rc608151865@nixpkgs.nixlore.dev>
In-Reply-To: <118685.patch.b30ee6df1718@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.patch.b30ee6df1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r608151865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7511,6 +7511,12 @@
>      githubId = 28323;
>      name = "Peter Simons";
>    };
> +  petrosagg = {

Please put this into a separate commit with the message ``maintainers: add petrosagg`` and sort it alphabetically.
