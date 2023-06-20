From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: 3.8.6 -> 3.9.2
Date: Tue, 20 Jun 2023 18:29:51 +0000
Message-ID: <238746.rc1235658935@nixpkgs.nixlore.dev>
In-Reply-To: <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
References: <238746@nixpkgs.nixlore.dev> <238746.patch.13dd515a9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238746#discussion_r1235658935
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jd-cli/default.nix b/pkgs/tools/security/jd-cli/default.nix
> @@ -11,7 +11,7 @@ javaPackages.mavenfod rec {
>      hash = "sha256-rRttA5H0A0c44loBzbKH7Waoted3IsOgxGCD2VM0U/Q=";
>    };
>  
> -  mvnHash = "sha256-EIam0rxmCBs/mpMck6ePFoQBQ6KYYNqJKVE32gdXPfE=";
> +  mvnHash = "sha256-kLpjMj05uC94/5vGMwMlFzLKNFOKeyNvq/vmB6pHTAo=";

(note to self) This package was up to date. Opened an enforce PR: intoolswetrust/jd-cli#94
