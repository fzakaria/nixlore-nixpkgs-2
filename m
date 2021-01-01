From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.15.1 -> 1.16.0
Date: Fri, 01 Jan 2021 02:16:04 +0000
Message-ID: <108085.rc550719824@nixpkgs.nixlore.dev>
In-Reply-To: <108085.patch.ac095ec1896e@nixpkgs.nixlore.dev>
References: <108085@nixpkgs.nixlore.dev> <108085.patch.ac095ec1896e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108085#discussion_r550719824
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -13,15 +13,15 @@ buildGoModule rec {
>    pname = "minikube";
>    version = "1.15.1";

Didn't the version changed?
