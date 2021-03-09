From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sollya: init at 0.7
Date: Tue, 09 Mar 2021 13:14:40 +0000
Message-ID: <115518.rc590357678@nixpkgs.nixlore.dev>
In-Reply-To: <115518.patch.c5462fa78861@nixpkgs.nixlore.dev>
References: <115518@nixpkgs.nixlore.dev> <115518.patch.c5462fa78861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115518#discussion_r590357678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/sollya/default.nix b/pkgs/development/interpreters/sollya/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
