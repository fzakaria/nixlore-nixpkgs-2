From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Wed, 25 May 2022 22:30:39 +0000
Message-ID: <170641.rc882164685@nixpkgs.nixlore.dev>
In-Reply-To: <170641.patch.4783dbbd351d@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.patch.4783dbbd351d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r882164685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14570,4 +14570,10 @@
>        fingerprint = "41EA 00B4 00F9 6970 1CB2  D3AF EF90 E3E9 8B8F 5C0B";
>      }];
>    };
> +  shrykewindgrace = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
