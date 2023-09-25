From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_3_1: init at 3.1.3
Date: Mon, 25 Sep 2023 09:44:12 +0000
Message-ID: <244893.rc1335649585@nixpkgs.nixlore.dev>
In-Reply-To: <244893.patch.f5449675faa5@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev> <244893.patch.f5449675faa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893#discussion_r1335649585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -256,7 +257,29 @@ in {

the sha265 of openssl_1_1 needs to be changed to hash, too
