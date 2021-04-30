From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Fri, 30 Apr 2021 15:34:15 +0000
Message-ID: <119963.rc623972952@nixpkgs.nixlore.dev>
In-Reply-To: <119963.patch.d68809b81a68@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev> <119963.patch.d68809b81a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963#discussion_r623972952
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -56,6 +56,7 @@ in
>        '';
>      };
>  
> +

Seems like this line was introduced on accident? (not a blocker but might make sense to remove)
