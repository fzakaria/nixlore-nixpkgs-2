From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnlfmt: init
Date: Wed, 04 Aug 2021 14:25:28 +0000
Message-ID: <132612.rc682667738@nixpkgs.nixlore.dev>
In-Reply-To: <132612.patch.4886108e60ad@nixpkgs.nixlore.dev>
References: <132612@nixpkgs.nixlore.dev> <132612.patch.4886108e60ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132612#discussion_r682667738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4001,6 +4001,16 @@
>        fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556";
>      }];
>    };
> +  gpanders = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
