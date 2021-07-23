From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nengo-gui: init at 0.4.8
Date: Fri, 23 Jul 2021 08:02:35 +0000
Message-ID: <130015.rc675377005@nixpkgs.nixlore.dev>
In-Reply-To: <130015.patch.e0448c3667b2@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev> <130015.patch.e0448c3667b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015#discussion_r675377005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/nengo-gui/default.nix b/pkgs/applications/science/machine-learning/nengo-gui/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, python3Packages
> +}:

```suggestion
{ lib, fetchFromGitHub, python3Packages }:
```
