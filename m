From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdoctor: init at 1.0.1
Date: Thu, 31 Aug 2023 19:14:17 +0000
Message-ID: <252621.rc1312113083@nixpkgs.nixlore.dev>
In-Reply-To: <252621.patch.278cba932be2@nixpkgs.nixlore.dev>
References: <252621@nixpkgs.nixlore.dev> <252621.patch.278cba932be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252621#discussion_r1312113083
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15780,6 +15780,12 @@
>        fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA";
>      }];
>    };
> +  sironheart = {

Split this in a separate commit (no need for a new PR).
