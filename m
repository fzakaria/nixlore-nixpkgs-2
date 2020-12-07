From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Mon, 07 Dec 2020 15:51:21 +0000
Message-ID: <106055.rc537614374@nixpkgs.nixlore.dev>
In-Reply-To: <106055.rc537091166@nixpkgs.nixlore.dev>
References: <106055@nixpkgs.nixlore.dev> <106055.rc537091166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106055#discussion_r537614374
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -268,12 +268,12 @@ in
>  
>    clion = buildClion rec {
>      name = "clion-${version}";
> -    version = "2020.2.5"; /* updated by script */
> +    version = "2020.3"; /* updated by script */

Huh not sure how to solve this
