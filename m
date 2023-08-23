From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-sam-cli: 1.90.0 -> 1.103.0
Date: Wed, 23 Aug 2023 09:46:20 +0000
Message-ID: <249774.rc1302767196@nixpkgs.nixlore.dev>
In-Reply-To: <249774@nixpkgs.nixlore.dev>
References: <249774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249774#discussion_r1302767196
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
> @@ -0,0 +1,52 @@
> +{ lib

I think this already exists under the name `mypy-boto3-builder`.
