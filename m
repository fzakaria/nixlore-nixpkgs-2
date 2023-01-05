From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Thu, 05 Jan 2023 00:24:22 +0000
Message-ID: <207420.rc1061990072@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.71a7045b3bf3@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.71a7045b3bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1061990072
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, django_4, fetchPypi }:

```suggestion
{ lib, buildPythonPackage, django_4, fetchPypi }:

```
