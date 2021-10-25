From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-exit: init at 1.2.0
Date: Mon, 25 Oct 2021 08:33:59 +0000
Message-ID: <136277.rc735374876@nixpkgs.nixlore.dev>
In-Reply-To: <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
References: <136277@nixpkgs.nixlore.dev> <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136277#discussion_r735374876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pylint-exit/default.nix b/pkgs/development/tools/pylint-exit/default.nix
> @@ -0,0 +1,37 @@
> +
> +{ lib, fetchFromGitHub, python3Packages }:

```suggestion
{ lib, fetchFromGitHub, python3Packages }:
```
