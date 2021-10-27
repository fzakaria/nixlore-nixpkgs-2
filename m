From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terranix: 2.3.0 -> 2.4.0
Date: Wed, 27 Oct 2021 19:13:18 +0000
Message-ID: <143156.rc737769915@nixpkgs.nixlore.dev>
In-Reply-To: <143156.patch.9d1c0dc59172@nixpkgs.nixlore.dev>
References: <143156@nixpkgs.nixlore.dev> <143156.patch.9d1c0dc59172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143156#discussion_r737769915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terranix/default.nix b/pkgs/applications/networking/cluster/terranix/default.nix
> @@ -3,13 +3,13 @@
>  stdenv.mkDerivation rec {
>  
>    pname = "terranix";

```suggestion
stdenv.mkDerivation rec {
  pname = "terranix";
```
