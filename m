From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Tue, 18 Jan 2022 23:11:22 +0000
Message-ID: <155541.rc787223865@nixpkgs.nixlore.dev>
In-Reply-To: <155541.patch.e33910576f08@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.patch.e33910576f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r787223865
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, python39Packages, fetchFromGitHub, runCommand, callPackage }:

```suggestion
{ lib, python39Packages, fetchFromGitHub, runCommand, callPackage }:

```
