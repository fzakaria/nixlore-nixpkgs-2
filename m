From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.24.0 -> 0.25.0
Date: Tue, 18 May 2021 10:10:54 +0000
Message-ID: <122770.rc634238872@nixpkgs.nixlore.dev>
In-Reply-To: <122770.rc633964753@nixpkgs.nixlore.dev>
References: <122770@nixpkgs.nixlore.dev> <122770.rc633964753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122770#discussion_r634238872
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -25,16 +25,16 @@ rustPlatform.buildRustPackage rec {
>    pname = "sequoia";

I'll push more commits including the one fixing this, after I'll get a comment from upstream at https://gitlab.com/sequoia-pgp/sequoia/-/merge_requests/1097 .
