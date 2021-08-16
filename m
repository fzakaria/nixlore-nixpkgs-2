From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saleae-logic-2: init at 2.3.33
Date: Mon, 16 Aug 2021 13:26:06 +0000
Message-ID: <134284.rc689535769@nixpkgs.nixlore.dev>
In-Reply-To: <134284.patch.655127e71726@nixpkgs.nixlore.dev>
References: <134284@nixpkgs.nixlore.dev> <134284.patch.655127e71726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134284#discussion_r689535769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4755,6 +4755,12 @@
>      githubId = 40566146;
>      name = "Jonas Braun";
>    };
> +  j-hui = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
