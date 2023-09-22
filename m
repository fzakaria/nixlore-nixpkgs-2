From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.camomile: add v2.0.0
Date: Fri, 22 Sep 2023 15:02:58 +0000
Message-ID: <242103.rc1334502706@nixpkgs.nixlore.dev>
In-Reply-To: <242103.patch.5414e0db5365@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev> <242103.patch.5414e0db5365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103#discussion_r1334502706
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -24,17 +25,9 @@ ocamlPackages.buildDunePackage {
>      sha256 = "nwXyOwDUbkMnyHPrvCvmToyONdbg5kJm2mt5rWrB6HA=";
>    };
>  
> -  patches = lib.lists.optional

approve 👍‍
