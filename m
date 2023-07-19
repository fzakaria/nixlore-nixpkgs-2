From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 07:19:33 +0000
Message-ID: <244152.rc1267647687@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1267084736@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1267084736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267647687
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/darwin/default.nix b/pkgs/applications/networking/browsers/chromium/darwin/default.nix
> @@ -0,0 +1,41 @@
> +{

For the uninitiated, what do these suffixes mean?

 - `-bin`
 - `-bin-unwrapped`
 - `-unwrapped`
