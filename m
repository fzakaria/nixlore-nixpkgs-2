From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-forgit: init at 22.11.0
Date: Tue, 22 Nov 2022 22:19:27 +0000
Message-ID: <202192.rc1029872792@nixpkgs.nixlore.dev>
In-Reply-To: <202192.patch.4682f63a73d0@nixpkgs.nixlore.dev>
References: <202192@nixpkgs.nixlore.dev> <202192.patch.4682f63a73d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202192#discussion_r1029872792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3288,6 +3288,15 @@
>        fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000";
>      }];
>    };
> +  deejayem = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
