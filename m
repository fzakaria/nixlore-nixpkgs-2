From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: init at 1.0.0-alpha.26.0.13
Date: Thu, 04 Nov 2021 21:54:15 +0000
Message-ID: <144547.rc743229887@nixpkgs.nixlore.dev>
In-Reply-To: <144547.patch.bebe27a8232b@nixpkgs.nixlore.dev>
References: <144547@nixpkgs.nixlore.dev> <144547.patch.bebe27a8232b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144547#discussion_r743229887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11639,6 +11639,12 @@
>      email = "4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains";
>      name = "Thomas Strobel";
>    };
> +  tshaynik = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
