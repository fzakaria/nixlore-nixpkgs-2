From: "Chili-Man" <Chili-Man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.15.1 -> 1.16.0
Date: Fri, 01 Jan 2021 03:56:29 +0000
Message-ID: <108085.rc550727194@nixpkgs.nixlore.dev>
In-Reply-To: <108085.rc550719824@nixpkgs.nixlore.dev>
References: <108085@nixpkgs.nixlore.dev> <108085.rc550719824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108085#discussion_r550727194
X-GitHub-Login: Chili-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -13,15 +13,15 @@ buildGoModule rec {
>    pname = "minikube";
>    version = "1.15.1";

ahh shoot, you're right; looks like I didnt push up that change
