From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.9.0 -> 0.10.0
Date: Thu, 05 Oct 2023 11:04:52 +0000
Message-ID: <259151.rc1347239973@nixpkgs.nixlore.dev>
In-Reply-To: <259151.rc1347195504@nixpkgs.nixlore.dev>
References: <259151@nixpkgs.nixlore.dev> <259151.rc1347195504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259151#discussion_r1347239973
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jujutsu/default.nix b/pkgs/applications/version-management/jujutsu/default.nix
> @@ -20,16 +20,16 @@
> [...]
> +  version = "0.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "martinvonz";
>      repo = "jj";
>      rev = "v${version}";
> -    sha256 = "sha256-5RN2xaH591/83iNXRcW9i/TyU5ndPZq3P/BesHM9I6w=";
> +    sha256 = "sha256-LJW4Px3K5cz6RJ4sUbwUXsp2+rzEW5wowi+DALHajYA=";

sure will do :)
