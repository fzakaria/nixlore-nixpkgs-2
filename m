From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azuredatastudio: 1.17.1 -> 1.20.0
Date: Sun, 29 Nov 2020 02:46:25 +0000
Message-ID: <93292.rc532133887@nixpkgs.nixlore.dev>
In-Reply-To: <93292.patch.b93241d40864@nixpkgs.nixlore.dev>
References: <93292@nixpkgs.nixlore.dev> <93292.patch.b93241d40864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93292#discussion_r532133887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/azuredatastudio.desktop b/pkgs/applications/misc/azuredatastudio/azuredatastudio.desktop
> @@ -0,0 +1,18 @@
> +[Desktop Entry]

Please use the appropriate function to create this file and place it inline with the default.nix.
