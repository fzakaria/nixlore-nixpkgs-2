From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:51:27 +0000
Message-ID: <143852.rc739806547@nixpkgs.nixlore.dev>
In-Reply-To: <143852.patch.965fcab96939@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev> <143852.patch.965fcab96939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#discussion_r739806547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/default.nix b/pkgs/development/libraries/qt-5/5.15/srcs/default.nix
> @@ -0,0 +1,43 @@
> +{

I don't think we need this file anymore. The framework name always maps to the name with json and the version is the same across.
