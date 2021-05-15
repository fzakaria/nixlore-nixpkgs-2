From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchwork: 3.18.0 -> 3.18.1
Date: Sat, 15 May 2021 14:56:11 +0000
Message-ID: <123112.rc632964613@nixpkgs.nixlore.dev>
In-Reply-To: <123112.rc632957000@nixpkgs.nixlore.dev>
References: <123112@nixpkgs.nixlore.dev> <123112.rc632957000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123112#discussion_r632964613
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb-patchwork/default.nix b/pkgs/applications/networking/ssb-patchwork/default.nix
> @@ -47,7 +47,7 @@ in
>        '';
>        homepage = "https://www.scuttlebutt.nz/";
>        license = licenses.agpl3;
> -      maintainers = with maintainers; [ asymmetric ninjatrappeur ];
> +      maintainers = with maintainers; [ asymmetric ninjatrappeur cyplo ];

not sure tbh, it's latest as of now;

are you okay with me being added to maintainers here ?
