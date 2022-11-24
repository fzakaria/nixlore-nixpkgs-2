From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokalize: init at 22.12.3
Date: Thu, 24 Nov 2022 23:12:08 +0000
Message-ID: <202740.rc1031904789@nixpkgs.nixlore.dev>
In-Reply-To: <202740.patch.a19951c5c508@nixpkgs.nixlore.dev>
References: <202740@nixpkgs.nixlore.dev> <202740.patch.a19951c5c508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202740#discussion_r1031904789
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9967,6 +9967,13 @@
>        fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564";
>      }];
>    };
> +  niknetniko = {

`maintainer-list` should be in a dedicated commit (in this same pull request).
