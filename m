From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: 1.6.0 -> 1.7.1
Date: Fri, 17 Dec 2021 08:46:42 +0000
Message-ID: <149093.rc771204800@nixpkgs.nixlore.dev>
In-Reply-To: <149093.patch.6738144fdef7@nixpkgs.nixlore.dev>
References: <149093@nixpkgs.nixlore.dev> <149093.patch.6738144fdef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149093#discussion_r771204800
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
> @@ -14,7 +14,7 @@ let
>    throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
>  
>    sha256 = {
> -    "x86_64-linux" = "sha256-n8i4ZqjugeUfXpTzVgIwVomfPk6HvPEbTZLe/jFgwFg=";
> +    "x86_64-linux" = "sha256-/XpG50xO5qooYbEP51MK6H2WEdB0mnFideplnSxoems=";
>      "i686-linux" = "sha256-lLGfhW6el2ZOcaykH1kTjGldXo7/0q5O8QnslnDlWAQ=";

Needs update.
