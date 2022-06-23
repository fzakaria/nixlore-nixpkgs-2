From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickable: init at 7.4.0
Date: Thu, 23 Jun 2022 16:44:43 +0000
Message-ID: <178760.rc905250534@nixpkgs.nixlore.dev>
In-Reply-To: <178760.patch.fa6b0f456e7e@nixpkgs.nixlore.dev>
References: <178760@nixpkgs.nixlore.dev> <178760.patch.fa6b0f456e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178760#discussion_r905250534
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fetchFromGitLab
> +, buildPythonPackage
> +, cookiecutter
> +, requests
> +, pyyaml
> +, jsonschema
> +, argcomplete
> +}:

```suggestion
}:

```
