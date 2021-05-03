From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init nimbo at 0.2.4
Date: Mon, 03 May 2021 23:22:05 +0000
Message-ID: <121633.rc625426463@nixpkgs.nixlore.dev>
In-Reply-To: <121633@nixpkgs.nixlore.dev>
References: <121633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633#discussion_r625426463
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, python3, fetchFromGitHub, awscli }:

```suggestion
{ lib, python3, fetchFromGitHub, awscli }:

```
