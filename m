From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: 3.8.6 -> 3.9.2
Date: Fri, 10 Nov 2023 06:15:38 +0000
Message-ID: <238746.rc1388957035@nixpkgs.nixlore.dev>
In-Reply-To: <238746.rc1235527301@nixpkgs.nixlore.dev>
References: <238746@nixpkgs.nixlore.dev> <238746.rc1235527301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238746#discussion_r1388957035
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -24,7 +24,7 @@ javaPackages.mavenfod rec {
>  
>    mvnFetchExtraArgs.dontConfigure = true;
>    mvnParameters = "-DskipTests";
> -  mvnHash = "sha256-2MVlF3QIWiDvUlnMH4RLi2Od57aoh8zK/OmHqztOnZ4=";
> +  mvnHash = "sha256-bzYBSrCS9Kp+qnVO60h915Or1VWabphwLEu6lcBULuc=";

nevermind, this was merged :)
