From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byrd: init at git-20200312
Date: Tue, 26 Jan 2021 08:06:51 +0000
Message-ID: <110831.rc564314586@nixpkgs.nixlore.dev>
In-Reply-To: <110831.patch.4b01132b14eb@nixpkgs.nixlore.dev>
References: <110831@nixpkgs.nixlore.dev> <110831.patch.4b01132b14eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110831#discussion_r564314586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29767,4 +29767,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  byrd = callPackage ../applications/terminal-emulators/byrd {};

Please sort this into a fitting category and sort there alphabetically.
