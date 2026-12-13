From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sun, 13 Dec 2026 17:17:15 +0000
Message-ID: <584100.rc4905237735@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.669332db47f7@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.669332db47f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4905237735
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213171715.6h6a4K7-QXEaYUAW_TJSXucJ4iOklY2L6GQSaN7hby4@z>

> diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
> @@ -42,19 +42,20 @@ buildPythonPackage (finalAttrs: {
>    dependencies = [
>      lazy
>      requests

Keep the list sorted, please
