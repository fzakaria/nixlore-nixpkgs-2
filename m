From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: init at 1.11
Date: Sun, 14 Mar 2021 16:52:22 +0000
Message-ID: <116321.rc593929286@nixpkgs.nixlore.dev>
In-Reply-To: <116321.patch.28d65e000c30@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev> <116321.patch.28d65e000c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321#discussion_r593929286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5524,6 +5524,12 @@
>      githubId = 7622248;
>      name = "Sebastian Zivota";
>    };
> +  locallycompact = {

Please put this into a separate commit with the message ``maintainers: add locallycompact``.
