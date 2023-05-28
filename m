From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Sun, 28 May 2023 19:27:59 +0000
Message-ID: <234506.rc1208631933@nixpkgs.nixlore.dev>
In-Reply-To: <234506.patch.de811dcf6913@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.patch.de811dcf6913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1208631933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11393,6 +11393,12 @@
>        fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564";
>      }];
>    };
> +  nielsegberts = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
