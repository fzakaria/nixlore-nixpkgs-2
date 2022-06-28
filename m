From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] A new section for file managers
Date: Tue, 28 Jun 2022 00:29:38 +0000
Message-ID: <179279.rc907914172@nixpkgs.nixlore.dev>
In-Reply-To: <179279.rc907260206@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev> <179279.rc907260206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279#discussion_r907914172
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25344,6 +25301,51 @@ with pkgs;
>  
>    appvm = callPackage ../applications/virtualization/appvm { };
>  
> +  ### APPLICATIONS/FILE-MANAGERS

I was merely reuniting them somehow...
