From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nengo-gui: init at 0.4.8
Date: Thu, 15 Jul 2021 20:51:34 +0000
Message-ID: <130015.rc670796804@nixpkgs.nixlore.dev>
In-Reply-To: <130015@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015#discussion_r670796804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nengo-gui/default.nix b/pkgs/development/python-modules/nengo-gui/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, buildPythonPackage,

```suggestion
{ lib, fetchFromGitHub, buildPythonPackage
```
