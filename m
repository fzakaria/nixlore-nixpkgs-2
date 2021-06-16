From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains: add mainPrograms
Date: Wed, 16 Jun 2021 23:21:00 +0000
Message-ID: <125498.rc653117158@nixpkgs.nixlore.dev>
In-Reply-To: <125498.patch.ec9b2e2424f6@nixpkgs.nixlore.dev>
References: <125498@nixpkgs.nixlore.dev> <125498.patch.ec9b2e2424f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125498#discussion_r653117158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/meta.nix b/pkgs/development/compilers/openjdk/meta.nix
> @@ -0,0 +1,8 @@
> +lib: with lib; {
> +  homepage = "http://openjdk.java.net/";

```suggestion
  homepage = "https://openjdk.java.net/";
```
