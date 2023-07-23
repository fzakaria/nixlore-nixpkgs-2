From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.1.0
Date: Sun, 23 Jul 2023 16:01:05 +0000
Message-ID: <164043.rc1271473700@nixpkgs.nixlore.dev>
In-Reply-To: <164043.patch.517a0d600d3b@nixpkgs.nixlore.dev>
References: <164043@nixpkgs.nixlore.dev> <164043.patch.517a0d600d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164043#discussion_r1271473700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7441,6 +7441,12 @@
>      githubId = 39707188;
>      name = "Lynn Dong";
>    };
> +  lyrain = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
