From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knit: init at 1.1.1
Date: Thu, 27 Jul 2023 00:57:03 +0000
Message-ID: <245632.rc1275619478@nixpkgs.nixlore.dev>
In-Reply-To: <245632.patch.6ed5db6e094f@nixpkgs.nixlore.dev>
References: <245632@nixpkgs.nixlore.dev> <245632.patch.6ed5db6e094f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245632#discussion_r1275619478
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4457,6 +4457,13 @@
>        fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0";
>      }];
>    };
> +  DrSensor = {

Put this in a separate commit.

Also, squash all fixups.
