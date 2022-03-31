From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-03-30
Date: Thu, 31 Mar 2022 08:05:06 +0000
Message-ID: <166489.rc839300814@nixpkgs.nixlore.dev>
In-Reply-To: <166489@nixpkgs.nixlore.dev>
References: <166489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166489#discussion_r839300814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -18,13 +18,13 @@
>  
>  buildPythonPackage rec {
>    pname = "ansible-lint";
> -  version = "5.4.0";
> +  version = "6.0.2";

That one was a bit more involved and was already done in https://github.com/NixOS/nixpkgs/pull/166283
