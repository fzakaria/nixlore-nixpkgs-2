From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: 2021-03-21 -> 2021-09-13
Date: Thu, 30 Sep 2021 15:14:57 +0000
Message-ID: <139980.rc719510254@nixpkgs.nixlore.dev>
In-Reply-To: <139980.patch.fa8cf43bec0a@nixpkgs.nixlore.dev>
References: <139980@nixpkgs.nixlore.dev> <139980.patch.fa8cf43bec0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139980#discussion_r719510254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
> @@ -6,13 +6,13 @@
>  stdenv.mkDerivation rec {
>  
>    pname = "home-manager";

```suggestion
  pname = "home-manager";
```
