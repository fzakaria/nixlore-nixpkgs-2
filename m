From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grakn: init at version 1.8.4
Date: Sun, 14 Mar 2021 18:13:37 +0000
Message-ID: <116334.rc593939628@nixpkgs.nixlore.dev>
In-Reply-To: <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev> <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334#discussion_r593939628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3393,6 +3393,12 @@
>        fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6";
>      }];
>    };
> +  haskie = {

Please put this into a separate commit with the message ``maintainers: add haskie``.
