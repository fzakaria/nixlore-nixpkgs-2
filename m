From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Mon, 11 Oct 2021 15:19:18 +0000
Message-ID: <138641.rc726212304@nixpkgs.nixlore.dev>
In-Reply-To: <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev> <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#discussion_r726212304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10216,6 +10216,11 @@ with pkgs;
>    unbound-full = unbound.override {

Why is this not unboundFull like other packages?
