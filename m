From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8822ce: init at v5.9.0.3b
Date: Thu, 26 Nov 2020 23:32:07 +0000
Message-ID: <101317.rc531253163@nixpkgs.nixlore.dev>
In-Reply-To: <101317.patch.22f7012f434b@nixpkgs.nixlore.dev>
References: <101317@nixpkgs.nixlore.dev> <101317.patch.22f7012f434b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101317#discussion_r531253163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6711,6 +6711,12 @@
>      githubId = 627831;
>      name = "Hoang Xuan Phu";
>    };
> +  pickfire = {

Please put this into a separate commit with the message ``maintainers: add pickfire``.
