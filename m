From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua: unstable-2023-09-28 -> 0.0.16
Date: Fri, 06 Oct 2023 12:12:55 +0000
Message-ID: <259368.rc1348640370@nixpkgs.nixlore.dev>
In-Reply-To: <259368.patch.db4a8e753b3f@nixpkgs.nixlore.dev>
References: <259368@nixpkgs.nixlore.dev> <259368.patch.db4a8e753b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259368#discussion_r1348640370
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
> @@ -49,6 +47,6 @@ rustPlatform.buildRustPackage {
>      homepage = "https://www.uiua.org/";
>      license = licenses.mit;
>      mainProgram = "uiua";
> -    maintainers = with maintainers; [ cafkafk ];
> +    maintainers = with maintainers; [ cafkafk tomasajt ];

:+1: cool, thanks for the cleanup
